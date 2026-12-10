library(tidyverse)
library(maps)

world_map <- map_data("world")
glimpse(world_map)

ggplot(world_map, aes(x=long, y=lat, group = group, fill = group))+
  geom_polygon(color = "green")+
  theme_bw()

usa <- world_map |> 
  filter(region == "USA")

usa_states <- map_data("state")

ggplot(usa_states, aes(long,lat,group = group,fill=region))+
  geom_polygon(color = "green")+
  theme_bw()

Study_Area <- usa_states |> 
  filter(region == "new hampshire" | region == "maine")

ggplot(Study_Area, aes(long,lat,group = group,fill=region))+
  geom_polygon()+
  theme_bw()

library(leaflet)

leaflet() |> 
  addTiles() |> 
  setView(lng = -68.823, lat = 44.591, zoom = 10)

leaflet() |> 
  addTiles() |> 
  setView(lng = -70.93, lat = 43.02, zoom = 10)
