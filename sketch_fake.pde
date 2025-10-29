import processing.data.JSONArray;
import processing.data.JSONObject;

void setup() {
int numberOfStations = 50;
int iterations = 1 * 1 * 1; 
JSONArray allData = new JSONArray();

int startTime = millis();

for (int i = 0; i < iterations; i++) {
  for (int j = 0; j < numberOfStations; j++) {
JSONObject entry = new JSONObject();

```
  int currentTime = startTime + (i * 15000);
  entry.setString("timestamp", nf(currentTime, 10)); 

  entry.setInt("station_id", j);

  float temperature = 20 + random(-3, 8);
  entry.setFloat("temperature", temperature);
  
  float humidity = 40 + random(-10, 10);
  entry.setFloat("humidity", humidity);
  
  allData.append(entry);
}
```

}

saveJSONArray(allData, "data.json");
println("Saved " + allData.size() + " records to data.json");
exit();
}
