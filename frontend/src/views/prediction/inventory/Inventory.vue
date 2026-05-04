<template>
  <div class="sales-prediction-container">
    <!-- 物品选择器 -->
    <a-select
      v-model="selectedDrugId" style="width: 300px"
      placeholder="请选择物品"
      @change="onDrugChange"
    >
      <a-select-option
        v-for="item in drugList"
        :key="item.id"
        :value="item.id"
      >
        {{ item.name }} - {{ item.typeName }}
      </a-select-option>
    </a-select>

    <!-- 预测图表区域 -->
    <div class="chart-container">
      <a-row :gutter="25">
        <a-col :span="16">
          <div
            id="sales-chart"
            class="sales-chart"
          ></div>
        </a-col>
        <a-col :span="8">
          <!-- 预测详情卡片 -->
          <a-card
            v-if="predictionData"
            class="prediction-details-card"
          >
            <template #title>
              <a-icon type="pie-chart"/>
              <strong style="margin-left: 8px;font-size: 18px">库存预测详情</strong>
            </template>
            <a-row :gutter="16">
              <a-col :span="24">
                <div class="detail-item">
                  <span class="detail-label">模型置信度</span>
                  <span
                    :class="[
            'detail-value',
          ]"
                  >
          {{ (predictionData.confidence * 100).toFixed(2) }}%
        </span>
                </div>
              </a-col>
              <a-col :span="24">
                <div class="detail-item">
                  <span class="detail-label">预测时间范围</span>
                  <span class="detail-value">
          {{ predictionData.dates[0] }} 至 {{ predictionData.dates[predictionData.dates.length - 1] }}
        </span>
                </div>
              </a-col>
              <a-col :span="24">
                <div class="detail-item">
                  <span class="detail-label">预测天数</span>
                  <span class="detail-value">
          {{ predictionData.dates.length }} 天
        </span>
                </div>
              </a-col>
            </a-row>
          </a-card>
        </a-col>
      </a-row>
    </div>
  </div>
</template>

<script>
import * as echarts from 'echarts'
export default {
  name: 'Sales',
  data () {
    return {
      selectedDrugId: 1,
      drugList: [],
      dataList: [],
      predictionData: null,
      chart: null
    }
  },
  mounted () {
    this.getDrugList()
    // 初始化图表
    this.$nextTick(() => {
      this.initChart()
    })
  },
  methods: {
    getDrugList () {
      this.$get('/cos/stock-info/queryAllStockList').then((r) => {
        this.drugList = r.data.data
        this.getDrugSales()
      })
    },
    getDrugSales (drugId = 1) {
      let drugInfo = this.drugList.find(item => item.id === drugId)
      this.$get('/cos/prediction/inventory', { name: drugInfo.name, typeId: drugInfo.typeId }).then((r) => {
        this.predictionData = r.data.data
        this.dataList = r.data.data
        this.updateChart()
      })
    },
    onDrugChange (value) {
      let drugInfo = this.drugList.find(item => item.id === value)
      this.$get('/cos/prediction/inventory', { name: drugInfo.name, typeId: drugInfo.typeId }).then((r) => {
        this.predictionData = r.data.data
        this.updateChart()
      })
    },
    initChart () {
      const chartDom = document.getElementById('sales-chart')
      this.chart = echarts.init(chartDom)
    },
    updateChart () {
      if (!this.chart || !this.predictionData) return

      const option = {
        title: {
          text: '物品库存预测'
        },
        tooltip: {
          trigger: 'axis'
        },
        xAxis: {
          type: 'category',
          data: this.predictionData.dates
        },
        yAxis: {
          type: 'value',
          name: '库存数量'
        },
        series: [
          {
            data: this.predictionData.predictedValues,
            type: 'line',
            smooth: true,
            markPoint: {
              data: [
                { type: 'max', name: '最大值' },
                { type: 'min', name: '最小值' }
              ]
            },
            markLine: {
              data: [
                { type: 'average', name: '平均值' }
              ]
            }
          }
        ]
      }
      this.chart.setOption(option)
    }
  },
  beforeDestroy () {
    if (this.chart) {
      this.chart.dispose()
    }
  }
}
</script>
<style scoped>
.sales-prediction-container {
  width: 100%;
  padding: 24px;
  background: linear-gradient(135deg, #f5f7fa 0%, #e4edf9 100%);
  min-height: 100vh;
  backdrop-filter: blur(10px);
}
/* 物品选择器美化 */
.ant-select {
  margin-bottom: 24px;
  box-shadow: 0 6px 16px rgba(0, 0, 0, 0.08);
  border-radius: 12px;
  overflow: hidden;
  width: 100% !important;
  max-width: 400px;
}

.ant-select-selector {
  border-radius: 12px !important;
  border: 2px solid #e8f0fe !important;
  background: linear-gradient(135deg, #ffffff 0%, #f8faff 100%) !important;
  padding: 4px 11px !important;
  transition: all 0.3s ease;
}

.ant-select-selector:hover {
  border-color: #4096ff !important;
  box-shadow: 0 0 0 2px rgba(64, 150, 255, 0.2) !important;
}

.ant-select-selection-item {
  font-weight: 500;
  color: #1d39c4;
}
.chart-container {
  width: 100%;
  margin-top: 24px;
  /*display: flex;*/
  /*flex-wrap: wrap;*/
  /*gap: 24px;*/
  /*align-items: flex-start;*/
}

.sales-chart {
  width: 100%;
  height: 520px;
  background: linear-gradient(135deg, #ffffff 0%, #fbfcff 100%);
  border-radius: 16px;
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
  padding: 24px;
  flex: 1;
  min-width: 700px;
  border: 1px solid rgba(0, 0, 0, 0.03);
  backdrop-filter: blur(10px);
}

.sales-chart::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 2px;
  background: linear-gradient(90deg, #4096ff, #52c41a);
  border-radius: 16px 16px 0 0;
}

.prediction-details-card {
  width: 380px;
  border-radius: 16px;
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
  padding: 0;
  background: linear-gradient(135deg, #ffffff 0%, #fafbff 100%);
  align-self: flex-start;
  height: fit-content;
  border: 1px solid rgba(0, 0, 0, 0.03);
  overflow: hidden;
  backdrop-filter: blur(10px);
}

.prediction-details-card :deep(.ant-card-head) {
  background: linear-gradient(135deg, #f0f7ff 0%, #e6f2ff 100%);
  border-bottom: 1px solid #d6e4ff;
  border-radius: 16px 16px 0 0;
  padding: 0 24px;
  min-height: 60px;
  display: flex;
  align-items: center;
}

.prediction-details-card :deep(.ant-card-head-title) {
  padding: 16px 0;
  display: flex;
  align-items: center;
}

.prediction-details-card :deep(.ant-card-body) {
  padding: 24px;
}

.prediction-details-card :deep(.anticon) {
  color: #1677ff;
  font-size: 20px;
}

.detail-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px 0;
  border-bottom: 1px dashed #f0f0f0;
  transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: relative;
}

.detail-item:last-child {
  border-bottom: none;
}

.detail-item:hover {
  transform: translateX(4px);
}

.detail-item:hover::before {
  content: '';
  position: absolute;
  left: -8px;
  top: 0;
  bottom: 0;
  width: 3px;
  background: linear-gradient(to bottom, #4096ff, #52c41a);
  border-radius: 0 4px 4px 0;
}

.detail-label {
  font-size: 15px;
  color: #595959;
  font-weight: 500;
  letter-spacing: 0.3px;
}

.detail-value {
  font-size: 17px;
  font-weight: 600;
  color: #262626;
  background: linear-gradient(135deg, #1d39c4, #0958d9);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}
.confidence-high {
  color: #52c41a !important;
  background: linear-gradient(135deg, #f6ffed 0%, #eafff5 100%);
  padding: 4px 12px;
  border-radius: 20px;
  font-weight: 600;
  border: 1px solid #b7eb8f;
}

.confidence-medium {
  color: #faad14 !important;
  background: linear-gradient(135deg, #fffbe6 0%, #fff8e0 100%);
  padding: 4px 12px;
  border-radius: 20px;
  font-weight: 600;
  border: 1px solid #ffe58f;
}

.confidence-low {
  color: #ff4d4f !important;
  background: linear-gradient(135deg, #fff2f0 0%, #ffeee6 100%);
  padding: 4px 12px;
  border-radius: 20px;
  font-weight: 600;
  border: 1px solid #ffccc7;
}
</style>
