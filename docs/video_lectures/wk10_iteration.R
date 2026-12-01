# data at https://ucd-rdavis.github.io/R-DAVIS/data/ca_wildfire_air.csv
library(tidyverse)
air <- read_csv("data/ca_wildfire_air.csv")


x <- c(1, 10, 100)
log10(x)
for(value in x){
  print(log10(value))
  }

air <- air %>% mutate(pm10_other = pm10 - pm10_fire)

air %>%
  group_by(city) %>%
  summarise(smoke_days = sum(pm10_fire > 0))
unique(air$city)
for(this_city in unique(air$city)){
  #temp_data <- air %>% filter(city == this_city,pm10_fire>0)
  #print(this_city)
  #print(nrow(temp_data))
  city_data <- filter(air, city == this_city)
  print(sum(city_data$pm10_fire > 0))
}

cities <- unique(air$city)
cities
smoke_days <- numeric(length(cities))   # six zeros, one per city
smoke_days <- rep(NA,length(cities))
names(smoke_days) <- cities
?seq_along
cities
seq_along(cities)

for (i in seq_along(cities)) {
  print(i)
  print(cities[i])
  city_data <- filter(air, city == cities[i])
  smoke_days[i] <- sum(city_data$pm10_fire > 0)
  print(smoke_days[i])
}


smoke_days



pollutants <- air %>% select(pm10, pm10_fire, ozone, ozone_fire)

class(lapply(X = pollutants,FUN = max))
class(sapply(X = pollutants, FUN = max))
class(sapply(X = pollutants, FUN = max,simplify = F))

round_mean <- function(x) {
  round(mean(x), 1)
}
sapply(pollutants, round_mean)

sapply(X = pollutants,FUN = function(x) round(mean(x),1))

unlist(lapply(X = pollutants,FUN = function(x) round(mean(x),1)))


sapply(X = cities, function(this_city) {
  city_data <- filter(air, city == this_city)
  sum(city_data$pm10_fire > 0)
})

worst_days <- lapply(cities, function(this_city) {
  city_data <- filter(air, city == this_city)
  worst <- which.max(city_data$pm10_fire)
  city_data[worst,]
})

worst_days

?bind_rows
bind_rows(worst_days)
for(this_city in cities{
  filter(air,city == this_city)
}
by_city <- split(air,air$city)
sapply(by_city,nrow)

air %>% group_by(city) %>% summarize(n())

files <- list.files("data/air_by_year", full.names = TRUE) 

lapply(files,read_csv)




