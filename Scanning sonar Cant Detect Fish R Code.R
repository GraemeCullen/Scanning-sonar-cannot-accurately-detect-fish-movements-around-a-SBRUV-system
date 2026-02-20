
# clear R of all objects
rm(list = ls())
gc() # to delete removed files 


# Load libraries 
{
library(sf)
library(dplyr)
library(mapview)
library(ggplot2)
library(ggmap)
library(tidyverse) 
library(terra)
library(visreg)
library(reshape)
library(stars)
library(mapview)
library(tidyterra)
library(mgcv)
# library(gamm4)
library(raster)
}

setwd("") # set your WD here


#Analysis


  

# Locating and loading in Data
  {
  
    # from 1452 "2 Rv2) // but straight from rasters"
    {
      
      # SA2
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA2_TIFs")
      # write.csv(Data, "SA2_Vid_Analysis_List_Rv1.csv", row.names = FALSE)
      
      
      
      # SA5
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA5_TIFs")
      # write.csv(Data, "SA5_Vid_Analysis_List_Rv1.csv", row.names = FALSE)
      
      # SA6
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA6_TIFs")
      # write.csv(Data, "SA6_Vid_Analysis_List_Rv1.csv", row.names = FALSE)
      
      # SA8
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA8_TIFs")
      # write.csv(Data, "SA8_Vid_Analysis_List_Rv1.csv", row.names = FALSE)
      
      # SA9 - Done with GAMs
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA9_TIFs")
      # write.csv(Data, "SA9_Vid_Analysis_List_Rv1.csv", row.names = FALSE)
      
      # SA10 - Done with GAMs
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs")
      #  write.csv(Data, "SA10_Vid_Analysis_List_Rv1.csv", row.names = FALSE)
      
      # SA11 - Done with GAMs
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA11_TIFs")
      # write.csv(Data, "SA11_Vid_Analysis_List_Rv1.csv", row.names = FALSE)
      
      # SA12 - Done with GAMs
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA12_TIFs")
      # write.csv(Data, "SA12_Vid_Analysis_List_Rv1_NEW.csv", row.names = FALSE)
      
    }
    
    # "Done properly - with GAMs?
    {
      
      # SA14 - Done with GAMs
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA14_TIFs")
      # write.csv(Data, "SA14_Vid_Analysis_List_Rv1_NEW.csv", row.names = FALSE)
      
      
      # SA13 - Done with GAMs
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA13_TIFs")
      # write.csv(Data, "SA13_Vid_Analysis_List_Rv2_NEW.csv", row.names = FALSE)
      
      
    }
    
    
}
  
  # SA1 - points
  {
  # Can't find TIFs on main PC - are they on the hard drive?
  # Work from points?
  # Points- is this processed properly?  probably not!
  setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA1_TIFs")
  # Data <- read.csv("SA1_Points_Rv_2.2_wCurDat.csv")
  
  head(Data)
  
  }
  
  # SA3 - DONE
  {
    
    # Rasters
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs/SA3_New_TIFs")
    
    # Load in rasters in a list
    file_list <- list.files(
      # path = "X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA7_TIFs/SA7_TIFs",
      path = "~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs/SA3_New_TIFs",
      pattern = "*.tif", full.names = TRUE)
    
    # Initialize an empty list to store data frames/ .tifs/raster
    data_list <- list()
    
    # Loop through each file
    {
      # Notes
      # can use while instead of for, if else, first run until a point
      for (file_path in file_list) {
        # Extract the file name without extension
        file_name <- tools::file_path_sans_ext(basename(file_path))
        
        # Replace commas and dashes with underscores in the file name - gsub is confusing but very useful (can also use dplyr replace() I believe)
        modified_name <- gsub("[,-]", "_", file_name)
        
        # Load the data from the file
        data <- terra::rast(file_path) 
        
        # rectify data - sonar data thing
        data <- rectify(data)
        
        # Assign the data to a variable with the modified name
        assign(modified_name, data)
        
        # add the data frame to the data_list 
        data_list[[modified_name]] <- data
      }
      
    }
    
    # Warning() - [rast] the data in this file are rotated. Use 'rectify' to fix that
    
    data_list
    head(data_list)
    
  }
  
  # SA10
  {
    
    # Rasters
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs")
    
    # Load in rasters in a list
    file_list <- list.files(
      # path = "X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA7_TIFs/SA7_TIFs",
      path = "~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs",
      pattern = "*.tif", full.names = TRUE)
    
    # Initialize an empty list to store data frames/ .tifs/raster
    data_list <- list()
    
    # Loop through each file
    {
      # Notes
      # can use while instead of for, if else, first run until a point
      for (file_path in file_list) {
        # Extract the file name without extension
        file_name <- tools::file_path_sans_ext(basename(file_path))
        
        # Replace commas and dashes with underscores in the file name - gsub is confusing but very useful (can also use dplyr replace() I believe)
        modified_name <- gsub("[,-]", "_", file_name)
        
        # Load the data from the file
        data <- terra::rast(file_path) 
        
        # rectify data - sonar data thing
        data <- rectify(data)
        
        # Assign the data to a variable with the modified name
        assign(modified_name, data)
        
        # add the data frame to the data_list 
        data_list[[modified_name]] <- data
      }
      
    }
    
    # Warning() - [rast] the data in this file are rotated. Use 'rectify' to fix that
    
    data_list
    head(data_list)
    
  }
  
  
  data_list
  head(data_list)
  
  # 1) Remove pre settlement
  {
    
    # SA3 Checks - doesnt need done
    {
      
      # First - looks fine
      #mapview(data_list$Nov27_2024_09_23_25)
      
      # last - looks fine
      #mapview(data_list$Nov27_2024_09_45_39)
      
    }
    
    # SA10
    {
      
      head(data_list)
      #mapview(data_list$Nov11_2024_15_02_45) # first seems okay
      
      names(data_list)
      #mapview(data_list$Nov11_2024_15_53_26) # last looks alright
      
    }
    
    
  }
  
  # 2) equalise with distance from sonar
  {
    
    library(terra)
    
    # Define slope value
    slope_value <- -0.0115  
    
    # Function to adjust one raster based on distance from its center
    adjust_raster <- function(r, slope_value) {
      # Get raster center (middle of extent)
      ext <- ext(r)
      center_x <- (ext[1] + ext[2]) / 2
      center_y <- (ext[3] + ext[4]) / 2
      sonar_point <- vect(cbind(center_x, center_y), crs = crs(r))  # make SpatVector point
      
      # Distance raster
      distance_r <- distance(r, sonar_point)
      
      # Apply slope correction
      adjusted_r <- r - slope_value * distance_r
      
      return(adjusted_r)
    }
    
    # Apply to full list
    adjusted_rasters <- lapply(data_list, adjust_raster, slope_value = slope_value)
    names(adjusted_rasters) <- names(data_list)
    
    # Example: compare original vs adjusted for the first raster
    plot(c(data_list[[1]], adjusted_rasters[[1]]), main = c("Original", "Adjusted"))
    
    head(adjusted_rasters)
    
    data_list <- adjusted_rasters
    
  }
  
  # 3) Deresolution (by factor of 2)
  {
    
    # Initialize list for resolution reduced by factor 2
    data_list_2 <- list()
    
    # Loop through each raster and aggregate by factor 2
    for (i in seq_along(data_list)) {
      data_list_2[[i]] <- aggregate(data_list[[i]], fact = 2, fun = mean)
    }
    
    # Keep the same names as original list
    names(data_list_2) <- names(data_list)
    
    # plot to check
    #mapview(data_list$Nov27_2024_09_24_36)
    #mapview(data_list_2$Nov27_2024_09_24_36)
  }
  
  head(data_list_2)
  
  # Filter here - Values over 12 removed
  {
    
    library(terra)
    
    # Filter function for a single SpatRaster
    filter_over_12 <- function(r) {
      r[r > 12] <- NA
      return(r)
    }
    
    # Apply to the whole list and preserve names
    data_list_2_filtered <- lapply(data_list_2, filter_over_12)
    names(data_list_2_filtered) <- names(data_list_2)
    
    
  }
  
  head(data_list_2_filtered)
  
  # 4) turn into binary 
  {
    
    library(terra)
    
    # Function to transform raster values while keeping original values
    transform_rasters <- function(data_list) {
      transformed_list <- list()  # Initialize an empty list to store results
      
      for (i in seq_along(data_list)) {
        r <- data_list[[i]]  # Extract the SpatRaster
        original_values <- values(r)  # Get the original cell values
        
        # Create transformed values
        transformed_values <- original_values
        transformed_values[transformed_values < 5] <- 1  
        transformed_values[transformed_values >= 5] <- 2  
        
        # Create a new SpatRaster with two layers: original and transformed
        r_transformed <- c(r, r)  
        names(r_transformed) <- c("original", "transformed")
        
        # Assign values
        values(r_transformed[[1]]) <- original_values
        values(r_transformed[[2]]) <- transformed_values
        
        # Store raster in list, keeping the same name as input
        transformed_list[[ names(data_list)[i] ]] <- r_transformed
      }
      
      return(transformed_list)
    }
    
    # Apply the transformation only to data_list_2
    transformed_list_2 <- transform_rasters(data_list_2_filtered)
    
    # Plot to check
    plot(transformed_list_2$Nov27_2024_09_24_36)
    # mapview(transformed_list_2$Nov27_2024_09_24_36)
    
    
  }
  
  head(transformed_list_2)
  
  # 5) divide and remove 1s
  {
    
    library(terra)
    
    # Function to compute differences between consecutive transformed rasters
    compute_differences <- function(transformed_list) {
      diff_rasters <- list()
      
      if (length(transformed_list) < 2) {
        stop("The list must contain at least two rasters to compute differences.")
      }
      
      # Extract only the "transformed" layer from each SpatRaster
      transformed_only <- lapply(transformed_list, function(r) r[["transformed"]])
      
      # Special calculation for raster 1: raster 2 / raster 1
      diff_rasters[[1]] <- transformed_only[[2]] / transformed_only[[1]]
      
      # Compute differences for the rest of the rasters, including the last one
      for (i in 2:length(transformed_only)) {
        if (i < length(transformed_only)) {
          diff_rasters[[i]] <- transformed_only[[i + 1]] / transformed_only[[i]]
        } else {
          diff_rasters[[i]] <- transformed_only[[i]] / transformed_only[[i - 1]]
        }
      }
      
      # Keep same names as input (except shifted since comparisons are between rasters)
      names(diff_rasters) <- names(transformed_list)
      
      return(diff_rasters)
    }
    
    # Apply the function only to transformed_list_2
    difference_rasters_2 <- compute_differences(transformed_list_2)
    
    # Function to set values of 1 to NA in difference rasters
    set_na_values <- function(difference_rasters) {
      return(lapply(difference_rasters, function(raster) {
        raster[raster == 1] <- NA
        return(raster)
      }))
    }
    
    # Apply NA conversion
    difference_rasters_2 <- set_na_values(difference_rasters_2)
    
    plot(difference_rasters_2$Nov27_2024_09_24_15)
    
    
  }
  
  head(difference_rasters_2)
  
  # 6) filter to remove 2 values and keep only 0.5 values
  {
    
    # Function to filter out the cells with value 2 from the rasters
    filter_rasters <- function(difference_rasters) {
      for (i in seq_along(difference_rasters)) {
        # Extract the raster
        raster <- difference_rasters[[i]]
        
        # Replace cells with value 2 with NA
        values(raster)[values(raster) == 2] <- NA
        
        # Store the filtered raster back into the list
        difference_rasters[[i]] <- raster
      }
      
      return(difference_rasters)
    }
    
    # Apply only to difference_rasters_2
    difference_rasters_2 <- filter_rasters(difference_rasters_2)
    
    # Peek 
     head(difference_rasters_2)
    
    
    
  }
  
  # Convert to points
  {
    
    head(difference_rasters_2)
    data_list <- difference_rasters_2
    
    # Convert to vector points - LOOP
    {
      # name each point after the raster name (date and time)
      
      # Create an empty list to store the vectors of points
      point_list <- list()
      
      # Loop through all the rasters in the data_list
      for (raster_name in names(data_list)) {
        # Convert raster to vector of points
        points <- terra::as.points(data_list[[raster_name]])
        
        # Assign names to the points based on the raster name
        names(points) <- raster_name
        
        # Store the points in the point_list
        point_list[[raster_name]] <- points
      }
    }
    
    
    # Check it works
    point_list # spatvector
    
    # New SA3 Sep 2025
     # setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs/SA3_NEW_SHP_Final_Sep2025")
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs/SA10_SHP_NewSep2025")
    # 
     # ~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs/
     
     ## Create a Shapefiles
     {
       # Save the spat vector list as shapefiles
       # output_dir <- "~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs/SA3_NEW_SHP_Final_Sep2025"
       output_dir <- "~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs/SA10_SHP_NewSep2025"
       
       for (raster_name in names(point_list)) {
         spat_vector <- point_list[[raster_name]]
         output_shapefile <- file.path(output_dir, paste0(raster_name, ".shp"))
         
         writeVector(spat_vector, output_shapefile, overwrite=TRUE)
       }
       
     }
     
    
  }
  
  # Load back in and combine
  {
    
    # setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs/SA3_NEW_SHP_Final_Sep2025")
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs/SA10_SHP_NewSep2025")
    
    # Initialize an empty list to store the loaded shapefiles
    shp_list <- list()
    
    # List all .shp files in the working directory
    shp_files <- list.files(pattern = "\\.shp$", full.names = TRUE)
    
    shp_files
    
    
    # Loop through each shapefile and load it
    for (shp_file in shp_files) {
      # Extract the time from the file name (assuming a specific format)
      time <- gsub(".shp$", "", basename(shp_file))
      
      # Load the shapefile
      shp_data <- st_read(shp_file)
      
      # Add a 'Time' column with the extracted time
      shp_data$Time <- time
      
      # Append the loaded shapefile to the list
      shp_list[[time]] <- shp_data
    }
    
    shp_list
    
    # Combine all loaded shapefiles into one layer
    combined_shapefile <- do.call(rbind, shp_list)
    
    combined_shapefile
    
    # Rename the 'geometry' column to 'x' and 'y'
    combined_shapefile$x <- st_coordinates(combined_shapefile)[, 1]
    combined_shapefile$y <- st_coordinates(combined_shapefile)[, 2]
    
  
  
  # check it worked
  combined_shapefile
  mapview(combined_shapefile)
  plot(combined_shapefile)
    
  }
  
  head(combined_shapefile)
  
  # make Tim Fixed - Tm_Fxd
  {
    
    # OLD
    
    # Create a new column 'Tm_Fxd' that assigns a numeric rank to each unique Time in chronological order
    #Data <- Data %>%
    #  arrange(Time) %>%  # Ensure data is sorted by Time
    #  mutate(Tim_Fxd = dense_rank(Time))
    
    #head(Data)
    #Data
    
    
    combined_shapefile$Tim_Fxd <- as.integer(factor(combined_shapefile$Time, 
                                                    levels = unique(combined_shapefile$Time)))
    
    head(combined_shapefile)
    combined_shapefile
    summary(combined_shapefile)
    
    
    
    
  }
  
  # Save and make into CSV
  {
    
    # setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs")
    
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs")
    
    # write_sf(combined_shapefile, "SA3_Combined_Points_RvSep2025_WIP12.9.25.shp")
    write_sf(combined_shapefile, "SA3_Combined_Points_RvSep2025_1.shp")
    
    df <- st_drop_geometry(combined_shapefile)   # removes geometry, keeps attributes
    head(df)
    
    # write.csv(df, "SA3_Combined_Points_RvSep2025_WIP12.9.25.csv", row.names = FALSE)
    write.csv(df, "SA10_Combined_Points_RvSep2025_1.csv", row.names = FALSE)
    
    # Data <- read.csv("SA3_Combined_Points_RvSep2025_WIP12.9.25.csv")
    Data <- read.csv("SA10_Combined_Points_RvSep2025_1.csv")
    head(Data)
    
  }
  
  # [NEED TO OPEN] merge points adjacent to each other - with arc adjusting for sonar beam
  {
    
    
    Dat_test <- Data # Data
    head(Dat_test)
    summary(Dat_test)
    
    # SKIP
    {
    # FROM: 2.9.1) Binary cleaning and DeRes (just 1) with Fish IDing and rules - all together full extent - WIP 2025 - arc accounting *******
    {
      
      # from other code
      # Rv2 - based on raster
      {
        
        Dat_test <- Data
        head(Dat_test)
        
        setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA7_TIFs/SA7_TIFs")
        
        # Code to base on Raster
        {
          
          library(terra)
          library(sf)
          library(dplyr)
          
          # 1. Load the raster
          r_file <- "Oct02,2024,12-38-48.tif"
          
          if (!file.exists(r_file)) stop("Raster file not found.")
          message("✔ Raster file loaded.")
          r_rot <- rast(r_file)
          
          # 2. Rectify if needed
          if (terra::is.rotated(r_rot)) {
            r <- terra::rectify(r_rot)
            message("✔ Raster was rotated and has been rectified.")
          } else {
            r <- r_rot
            message("✔ Raster was not rotated, using as-is.")
          }
          
          # 3. Convert to polygons
          r_poly <- terra::as.polygons(r)
          message("✔ Raster converted to polygons.")
          
          # 4. Convert to sf
          r_sf <- sf::st_as_sf(r_poly)
          message("✔ Polygons converted to sf.")
          
          # 5. Fix geometry types and remove invalid ones
          valid_types <- c("POLYGON", "MULTIPOLYGON")
          r_sf <- r_sf[st_geometry_type(r_sf) %in% valid_types, ]
          message("✔ Filtered to keep only POLYGON and MULTIPOLYGON geometries.")
          
          r_sf <- r_sf[!st_is_empty(r_sf), ]
          message("✔ Removed empty geometries.")
          
          # 6. Define sonar location (adjust if needed to match CRS of raster)
          # Use the raster's center as a fallback example
          sonar_origin <- st_point(c(mean(st_bbox(r_sf)[c("xmin", "xmax")]),
                                     mean(st_bbox(r_sf)[c("ymin", "ymax")]))) |> 
            st_sfc(crs = st_crs(r_sf))
          
          # 7. Compute centroid and distance to sonar
          r_sf <- r_sf |>
            mutate(
              centroid = st_centroid(geometry),
              D_to_Son = as.numeric(st_distance(centroid, sonar_origin))
            )
          message("✔ Centroids and distances to sonar calculated.")
          
          # 8. Compute width/height/aspect ratio from bounding boxes safely
          get_bbox_dims <- function(geom) {
            bb <- st_bbox(geom)
            width <- bb["xmax"] - bb["xmin"]
            height <- bb["ymax"] - bb["ymin"]
            aspect_ratio <- ifelse(height == 0, NA, width / height)
            return(data.frame(width = width, height = height, aspect_ratio = aspect_ratio))
          }
          
          bbox_df <- do.call(rbind, lapply(r_sf$geometry, get_bbox_dims))
          
          r_sf <- bind_cols(r_sf, bbox_df)
          message("✔ Bounding box dimensions and aspect ratio calculated.")
          
          # 9. Bin distances and summarize
          summary_df <- r_sf %>%
            mutate(dist_bin = cut(D_to_Son, breaks = seq(0, max(D_to_Son, na.rm = TRUE), by = 1))) %>%
            group_by(dist_bin) %>%
            summarize(
              mean_aspect_ratio = mean(aspect_ratio, na.rm = TRUE),
              mean_width = mean(width, na.rm = TRUE),
              n_cells = n()
            )
          
          message("✔ Summary by distance bin complete.")
          
          # 10. View result
          print(summary_df, n = 50)
          
          
        }
        
        summary_df
        
        # modified merge function
        {
          
          # Add your summary table from the raster step here:
          merge_width_lookup <- data.frame(
            dist_bin = c("(0,1]", "(1,2]"),
            merge_width = c(5.84, 1.64) # From your raster analysis
          )
          
          # Convert bin labels to numeric breaks
          merge_width_lookup$lower <- as.numeric(gsub("\\((.*),.*\\]", "\\1", merge_width_lookup$dist_bin))
          merge_width_lookup$upper <- as.numeric(gsub(".*,(.*)\\]", "\\1", merge_width_lookup$dist_bin))
          
          # Modified merging function using bin lookup
          merge_distance_scaled_rows <- function(df, sonar_threshold) {
            merged_df <- data.frame()
            
            while (nrow(df) > 0) {
              base_row <- df[1, ]
              
              # Find appropriate bin from lookup table
              bin_row <- merge_width_lookup %>%
                filter(base_row$D_to_Son > lower & base_row$D_to_Son <= upper)
              
              if (nrow(bin_row) == 0) {
                dynamic_xy_threshold <- 1  # fallback if no bin match
              } else {
                dynamic_xy_threshold <- bin_row$merge_width[1]
              }
              
              # Find similar rows
              similar_rows <- df %>%
                filter(
                  abs(Sonar_Reading - base_row$Sonar_Reading) < sonar_threshold &
                    abs(x - base_row$x) < dynamic_xy_threshold &
                    abs(y - base_row$y) < dynamic_xy_threshold
                )
              
              avg_row <- base_row
              
              num_cols <- sapply(similar_rows, is.numeric)
              avg_row[names(num_cols)[num_cols]] <- lapply(similar_rows[names(num_cols)[num_cols]], mean, na.rm = TRUE)
              
              logi_cols <- sapply(similar_rows, is.logical)
              avg_row[names(logi_cols)[logi_cols]] <- lapply(similar_rows[names(logi_cols)[logi_cols]], any)
              
              chr_cols <- sapply(similar_rows, function(x) is.character(x) || is.factor(x))
              avg_row[names(chr_cols)[chr_cols]] <- lapply(similar_rows[names(chr_cols)[chr_cols]], function(x) x[1])
              
              merged_df <- bind_rows(merged_df, avg_row)
              
              df <- df[!rownames(df) %in% rownames(similar_rows), ]
            }
            
            return(merged_df)
          }
          
          
        }
        
        # Apply to my data
        {
          
          
          
          merged_points <- Dat_test %>%
            group_by(Time) %>%
            group_modify(~ merge_distance_scaled_rows(.x, sonar_threshold = 20)) %>%
            ungroup()
          
          
        }
        
        merged_points
        
      }
      
    }
    
    # New/ modified 
    # Rv1
    {
      
      # --- Libraries ---
      library(terra)
      library(sf)
      library(dplyr)
      
      # ------------------
      # 1. Raster analysis
      # ------------------
      
      r_file <- "Oct02,2024,12-38-48.tif"
      if (!file.exists(r_file)) stop("Raster file not found.")
      message("✔ Raster file loaded.")
      
      r_rot <- rast(r_file)
      
      if (terra::is.rotated(r_rot)) {
        r <- terra::rectify(r_rot)
        message("✔ Raster was rotated and has been rectified.")
      } else {
        r <- r_rot
        message("✔ Raster was not rotated, using as-is.")
      }
      
      # Convert to polygons
      r_poly <- terra::as.polygons(r)
      message("✔ Raster converted to polygons.")
      
      # Convert to sf
      r_sf <- sf::st_as_sf(r_poly)
      message("✔ Polygons converted to sf.")
      
      # Keep only valid geometries
      valid_types <- c("POLYGON", "MULTIPOLYGON")
      r_sf <- r_sf[st_geometry_type(r_sf) %in% valid_types, ]
      r_sf <- r_sf[!st_is_empty(r_sf), ]
      message("✔ Filtered to keep only POLYGON/MULTIPOLYGON and removed empty geometries.")
      
      # Sonar origin (center of raster extent)
      sonar_origin <- st_point(c(mean(st_bbox(r_sf)[c("xmin", "xmax")]),
                                 mean(st_bbox(r_sf)[c("ymin", "ymax")]))) |>
        st_sfc(crs = st_crs(r_sf))
      
      # Centroid + distance
      r_sf <- r_sf |>
        mutate(
          centroid = st_centroid(geometry),
          D_to_Son = as.numeric(st_distance(centroid, sonar_origin))
        )
      message("✔ Centroids and distances to sonar calculated.")
      
      # Bounding box dims
      get_bbox_dims <- function(geom) {
        bb <- st_bbox(geom)
        width <- bb["xmax"] - bb["xmin"]
        height <- bb["ymax"] - bb["ymin"]
        aspect_ratio <- ifelse(height == 0, NA, width / height)
        return(data.frame(width = width, height = height, aspect_ratio = aspect_ratio))
      }
      
      bbox_df <- do.call(rbind, lapply(r_sf$geometry, get_bbox_dims))
      r_sf <- bind_cols(r_sf, bbox_df)
      message("✔ Bounding box dimensions and aspect ratio calculated.")
      
      # Summarize by distance bins
      summary_df <- r_sf %>%
        mutate(dist_bin = cut(D_to_Son,
                              breaks = seq(0, max(D_to_Son, na.rm = TRUE) + 1, by = 1))) %>%
        group_by(dist_bin) %>%
        summarize(
          mean_aspect_ratio = mean(aspect_ratio, na.rm = TRUE),
          mean_width = mean(width, na.rm = TRUE),
          n_cells = n(),
          .groups = "drop"
        )
      
      message("✔ Summary by distance bin complete.")
      print(summary_df, n = 50)
      
      
      # ------------------------
      # 2. Merge function setup
      # ------------------------
      
      # Lookup table from raster analysis (fill in your values!)
      merge_width_lookup <- data.frame(
        dist_bin = c("(0,1]", "(1,2]"),        # add more bins if needed
        merge_width = c(5.84, 1.64)            # replace with summary_df$mean_width if desired
      )
      
      # Parse lower/upper bounds
      merge_width_lookup$lower <- as.numeric(gsub("\\((.*),.*\\]", "\\1", merge_width_lookup$dist_bin))
      merge_width_lookup$upper <- as.numeric(gsub(".*,(.*)\\]", "\\1", merge_width_lookup$dist_bin))
      
      
      # Safe merge function
      merge_distance_scaled_rows <- function(df, sonar_threshold) {
        merged_df <- data.frame()
        
        while (nrow(df) > 0) {
          base_row <- df[1, ]
          
          # Match bin
          bin_row <- merge_width_lookup[
            merge_width_lookup$lower < base_row$D_to_Son &
              base_row$D_to_Son <= merge_width_lookup$upper, ]
          
          # Fallback if no match
          if (nrow(bin_row) == 0) {
            dynamic_xy_threshold <- 1
          } else {
            dynamic_xy_threshold <- bin_row$merge_width[1]
          }
          
          # Find similar rows
          similar_rows <- df %>%
            filter(
              abs(Sonar_Reading - base_row$Sonar_Reading) < sonar_threshold &
                abs(x - base_row$x) < dynamic_xy_threshold &
                abs(y - base_row$y) < dynamic_xy_threshold
            )
          
          avg_row <- base_row
          
          # Average numeric cols
          num_cols <- sapply(similar_rows, is.numeric)
          avg_row[names(num_cols)[num_cols]] <- lapply(similar_rows[names(num_cols)[num_cols]], mean, na.rm = TRUE)
          
          # Logical cols
          logi_cols <- sapply(similar_rows, is.logical)
          avg_row[names(logi_cols)[logi_cols]] <- lapply(similar_rows[names(logi_cols)[logi_cols]], any)
          
          # Character/factor cols
          chr_cols <- sapply(similar_rows, function(x) is.character(x) || is.factor(x))
          avg_row[names(chr_cols)[chr_cols]] <- lapply(similar_rows[names(chr_cols)[chr_cols]], function(x) x[1])
          
          merged_df <- bind_rows(merged_df, avg_row)
          
          df <- df[!rownames(df) %in% rownames(similar_rows), ]
        }
        
        return(merged_df)
      }
      
      
      # -------------------
      # 3. Apply to points
      # -------------------
      
      # Convert to sf using existing x,y
      Dat_test_sf <- st_as_sf(Dat_test, coords = c("x", "y"), crs = st_crs(r_sf))
      
      # Compute distance to sonar
      Dat_test_sf$D_to_Son <- as.numeric(st_distance(Dat_test_sf, sonar_origin))
      
      # Drop geometry but keep all attributes (original x,y are still in Dat_test)
      Dat_test <- Dat_test_sf |>
        st_drop_geometry()
      
      # Add back coordinates explicitly from geometry (if you need exact transformed ones)
      # coords <- st_coordinates(Dat_test_sf)
      # Dat_test$x <- coords[,1]
      # Dat_test$y <- coords[,2]
      
      # Ensure Sonar_Reading exists
      if (!"Sonar_Reading" %in% names(Dat_test)) {
        Dat_test$Sonar_Reading <- Dat_test$Nov27_2024
      }
      
      # Group + merge
      merged_points <- Dat_test %>%
        group_by(Time) %>%
        group_modify(~ merge_distance_scaled_rows(.x, sonar_threshold = 20)) %>%
        ungroup()
      
      message("✔ Merging complete.")
      head(merged_points)
      
      
      
      
      
      
    }
    
    # Rv2
    {
      
      # --- Libraries ---
      library(terra)
      library(sf)
      library(dplyr)
      
      # ------------------
      # 1. Raster analysis
      # ------------------
      
      r_file <- "Oct02,2024,12-38-48.tif"
      if (!file.exists(r_file)) stop("Raster file not found.")
      message("✔ Raster file loaded.")
      
      r_rot <- rast(r_file)
      
      if (terra::is.rotated(r_rot)) {
        r <- terra::rectify(r_rot)
        message("✔ Raster was rotated and has been rectified.")
      } else {
        r <- r_rot
        message("✔ Raster was not rotated, using as-is.")
      }
      
      # Convert to polygons
      r_poly <- terra::as.polygons(r)
      message("✔ Raster converted to polygons.")
      
      # Convert to sf
      r_sf <- sf::st_as_sf(r_poly)
      message("✔ Polygons converted to sf.")
      
      # Keep only valid geometries
      valid_types <- c("POLYGON", "MULTIPOLYGON")
      r_sf <- r_sf[st_geometry_type(r_sf) %in% valid_types, ]
      r_sf <- r_sf[!st_is_empty(r_sf), ]
      message("✔ Filtered to keep only POLYGON/MULTIPOLYGON and removed empty geometries.")
      
      # Sonar origin (center of raster extent)
      sonar_origin <- st_point(c(mean(st_bbox(r_sf)[c("xmin", "xmax")]),
                                 mean(st_bbox(r_sf)[c("ymin", "ymax")]))) |>
        st_sfc(crs = st_crs(r_sf))
      
      # Centroid + distance
      r_sf <- r_sf |>
        mutate(
          centroid = st_centroid(geometry),
          D_to_Son = as.numeric(st_distance(centroid, sonar_origin))
        )
      message("✔ Centroids and distances to sonar calculated.")
      
      # Bounding box dims
      get_bbox_dims <- function(geom) {
        bb <- st_bbox(geom)
        width <- bb["xmax"] - bb["xmin"]
        height <- bb["ymax"] - bb["ymin"]
        aspect_ratio <- ifelse(height == 0, NA, width / height)
        return(data.frame(width = width, height = height, aspect_ratio = aspect_ratio))
      }
      
      bbox_df <- do.call(rbind, lapply(r_sf$geometry, get_bbox_dims))
      r_sf <- bind_cols(r_sf, bbox_df)
      message("✔ Bounding box dimensions and aspect ratio calculated.")
      
      # Summarize by distance bins
      summary_df <- r_sf %>%
        mutate(dist_bin = cut(D_to_Son,
                              breaks = seq(0, max(D_to_Son, na.rm = TRUE) + 1, by = 1))) %>%
        group_by(dist_bin) %>%
        summarize(
          mean_aspect_ratio = mean(aspect_ratio, na.rm = TRUE),
          mean_width = mean(width, na.rm = TRUE),
          n_cells = n(),
          .groups = "drop"
        )
      
      # Summarize by distance bins
      summary_df <- r_sf %>%
        mutate(dist_bin = cut(D_to_Son,
                              breaks = seq(0, max(D_to_Son, na.rm = TRUE) + 1, by = 1))) %>%
        group_by(dist_bin) %>%
        summarize(
          mean_aspect_ratio = mean(aspect_ratio, na.rm = TRUE),
          mean_width = mean(width, na.rm = TRUE),
          n_cells = n(),
          .groups = "drop"
        )
      
      # 🚩 Drop geometry to make this a plain tibble
      summary_df <- st_drop_geometry(summary_df)
      
      
      
      message("✔ Summary by distance bin complete.")
      print(summary_df, n = 50)
      
      
      # ------------------------
      # 2. Merge function setup
      # ------------------------
      
      # Build lookup automatically from summary_df
      merge_width_lookup <- summary_df %>%
        filter(!is.na(dist_bin)) %>%
        select(dist_bin, merge_width = mean_width)
      
      # Parse lower/upper bounds
      merge_width_lookup$lower <- as.numeric(gsub("\\((.*),.*\\]", "\\1", merge_width_lookup$dist_bin))
      merge_width_lookup$upper <- as.numeric(gsub(".*,(.*)\\]", "\\1", merge_width_lookup$dist_bin))
      
      # Safe merge function
      merge_distance_scaled_rows <- function(df, sonar_threshold) {
        merged_df <- data.frame()
        
        while (nrow(df) > 0) {
          base_row <- df[1, ]
          
          # Match bin
          bin_row <- merge_width_lookup[
            merge_width_lookup$lower < base_row$D_to_Son &
              base_row$D_to_Son <= merge_width_lookup$upper, ]
          
          # Fallback if no match
          if (nrow(bin_row) == 0) {
            dynamic_xy_threshold <- 1
          } else {
            dynamic_xy_threshold <- bin_row$merge_width[1]
          }
          
          # Find similar rows
          similar_rows <- df %>%
            filter(
              abs(Sonar_Reading - base_row$Sonar_Reading) < sonar_threshold &
                abs(x - base_row$x) < dynamic_xy_threshold &
                abs(y - base_row$y) < dynamic_xy_threshold
            )
          
          avg_row <- base_row
          
          # Average numeric cols
          num_cols <- sapply(similar_rows, is.numeric)
          avg_row[names(num_cols)[num_cols]] <- lapply(similar_rows[names(num_cols)[num_cols]], mean, na.rm = TRUE)
          
          # Logical cols
          logi_cols <- sapply(similar_rows, is.logical)
          avg_row[names(logi_cols)[logi_cols]] <- lapply(similar_rows[names(logi_cols)[logi_cols]], any)
          
          # Character/factor cols
          chr_cols <- sapply(similar_rows, function(x) is.character(x) || is.factor(x))
          avg_row[names(chr_cols)[chr_cols]] <- lapply(similar_rows[names(chr_cols)[chr_cols]], function(x) x[1])
          
          merged_df <- bind_rows(merged_df, avg_row)
          
          df <- df[!rownames(df) %in% rownames(similar_rows), ]
        }
        
        return(merged_df)
      }
      
      
      # -------------------
      # 3. Apply to points
      # -------------------
      
      # Make sf object for distance
      Dat_test_sf <- st_as_sf(Dat_test, coords = c("x", "y"), crs = st_crs(r_sf))
      
      # Distance to sonar
      Dat_test$D_to_Son <- as.numeric(st_distance(Dat_test_sf, sonar_origin))
      
      # Add back coords explicitly
      coords <- st_coordinates(Dat_test_sf)
      Dat_test$x <- coords[,1]
      Dat_test$y <- coords[,2]
      
      # Ensure Sonar_Reading exists
      if (!"Sonar_Reading" %in% names(Dat_test)) {
        Dat_test$Sonar_Reading <- Dat_test$Nov27_2024
      }
      
      # Group + merge
      merged_points <- Dat_test %>%
        group_by(Time) %>%
        group_modify(~ merge_distance_scaled_rows(.x, sonar_threshold = 20)) %>%
        ungroup()
      
      message("✔ Merging complete.")
      head(merged_points)
      
      
    }
    
    # Rv3
    {
      
      # --------------------------------------------------
      # Libraries
      # --------------------------------------------------
      library(terra)
      library(sf)
      library(dplyr)
      
      # --------------------------------------------------
      # 1. Load and preprocess raster
      # --------------------------------------------------
      r_file <- "Oct02,2024,12-38-48.tif"
      
      if (!file.exists(r_file)) stop("Raster file not found.")
      message("✔ Raster file loaded.")
      
      r_rot <- rast(r_file)
      
      if (terra::is.rotated(r_rot)) {
        r <- terra::rectify(r_rot)
        message("✔ Raster was rotated and has been rectified.")
      } else {
        r <- r_rot
        message("✔ Raster was not rotated, using as-is.")
      }
      
      # Convert to polygons
      r_poly <- terra::as.polygons(r)
      message("✔ Raster converted to polygons.")
      
      # Convert to sf
      r_sf <- sf::st_as_sf(r_poly)
      message("✔ Polygons converted to sf.")
      
      # Keep only valid polygons
      valid_types <- c("POLYGON", "MULTIPOLYGON")
      r_sf <- r_sf[sf::st_geometry_type(r_sf) %in% valid_types, ]
      r_sf <- r_sf[!sf::st_is_empty(r_sf), ]
      message("✔ Filtered to keep only POLYGON/MULTIPOLYGON and removed empty geometries.")
      
      # --------------------------------------------------
      # 2. Distance + geometry features
      # --------------------------------------------------
      # Define sonar origin = raster center
      sonar_origin <- st_point(c(mean(st_bbox(r_sf)[c("xmin", "xmax")]),
                                 mean(st_bbox(r_sf)[c("ymin", "ymax")]))) |>
        st_sfc(crs = st_crs(r_sf))
      
      # Centroids and distances
      r_sf <- r_sf |>
        dplyr::mutate(
          centroid = st_centroid(geometry),
          D_to_Son = as.numeric(st_distance(centroid, sonar_origin))
        )
      message("✔ Centroids and distances to sonar calculated.")
      
      # Bounding box measures
      get_bbox_dims <- function(geom) {
        bb <- st_bbox(geom)
        width <- bb["xmax"] - bb["xmin"]
        height <- bb["ymax"] - bb["ymin"]
        aspect_ratio <- ifelse(height == 0, NA, width / height)
        data.frame(width = width, height = height, aspect_ratio = aspect_ratio)
      }
      
      bbox_df <- do.call(rbind, lapply(r_sf$geometry, get_bbox_dims))
      r_sf <- dplyr::bind_cols(r_sf, bbox_df)
      message("✔ Bounding box dimensions and aspect ratio calculated.")
      
      # --------------------------------------------------
      # 3. Summarize by distance bin
      # --------------------------------------------------
      summary_df <- r_sf %>%
        dplyr::mutate(dist_bin = cut(D_to_Son,
                                     breaks = seq(0, max(D_to_Son, na.rm = TRUE) + 1, by = 1))) %>%
        dplyr::group_by(dist_bin) %>%
        dplyr::summarize(
          mean_aspect_ratio = mean(aspect_ratio, na.rm = TRUE),
          mean_width = mean(width, na.rm = TRUE),
          n_cells = dplyr::n(),
          .groups = "drop"
        )
      
      summary_df <- sf::st_drop_geometry(summary_df)
      message("✔ Summary by distance bin complete.")
      print(summary_df, n = 50)
      
      # --------------------------------------------------
      # 4. Build merge width lookup from summary
      # --------------------------------------------------
      merge_width_lookup <- summary_df %>%
        dplyr::filter(!is.na(dist_bin)) %>%
        dplyr::select(dist_bin, merge_width = mean_width)
      
      # Extract bin edges
      merge_width_lookup$lower <- as.numeric(gsub("\\((.*),.*\\]", "\\1", merge_width_lookup$dist_bin))
      merge_width_lookup$upper <- as.numeric(gsub(".*,(.*)\\]", "\\1", merge_width_lookup$dist_bin))
      
      # --------------------------------------------------
      # 5. Merge function
      # --------------------------------------------------
      merge_distance_scaled_rows <- function(df, sonar_threshold) {
        merged_df <- data.frame()
        
        while (nrow(df) > 0) {
          base_row <- df[1, ]
          
          # Find matching bin for base row
          bin_row <- merge_width_lookup %>%
            dplyr::filter(base_row$D_to_Son > lower & base_row$D_to_Son <= upper)
          
          if (nrow(bin_row) == 0) {
            dynamic_xy_threshold <- 1  # fallback
          } else {
            dynamic_xy_threshold <- bin_row$merge_width[1]
          }
          
          # Find similar rows
          similar_rows <- df %>%
            dplyr::filter(
              abs(Sonar_Reading - base_row$Sonar_Reading) < sonar_threshold &
                abs(x - base_row$x) < dynamic_xy_threshold &
                abs(y - base_row$y) < dynamic_xy_threshold
            )
          
          avg_row <- base_row
          
          # Average numeric cols
          num_cols <- sapply(similar_rows, is.numeric)
          avg_row[names(num_cols)[num_cols]] <- lapply(similar_rows[names(num_cols)[num_cols]], mean, na.rm = TRUE)
          
          # Logical = OR
          logi_cols <- sapply(similar_rows, is.logical)
          avg_row[names(logi_cols)[logi_cols]] <- lapply(similar_rows[names(logi_cols)[logi_cols]], any)
          
          # Character = first
          chr_cols <- sapply(similar_rows, function(x) is.character(x) || is.factor(x))
          avg_row[names(chr_cols)[chr_cols]] <- lapply(similar_rows[names(chr_cols)[chr_cols]], function(x) x[1])
          
          merged_df <- dplyr::bind_rows(merged_df, avg_row)
          
          df <- df[!rownames(df) %in% rownames(similar_rows), ]
        }
        
        return(merged_df)
      }
      
      # --------------------------------------------------
      # 6. Apply to point dataset
      # --------------------------------------------------
      # Example: assume Dat_test exists with x, y, Time, Nov27_2024, Tim_Fxd
      
      # Convert to sf
      Dat_test_sf <- st_as_sf(Dat_test, coords = c("x", "y"), crs = st_crs(r_sf))
      
      # Distance to sonar
      Dat_test$D_to_Son <- as.numeric(st_distance(Dat_test_sf, sonar_origin))
      
      # Add back coords
      coords <- st_coordinates(Dat_test_sf)
      Dat_test$x <- coords[,1]
      Dat_test$y <- coords[,2]
      
      # Ensure Sonar_Reading column
      if (!"Sonar_Reading" %in% names(Dat_test)) {
        Dat_test$Sonar_Reading <- Dat_test$Nov27_2024
      }
      
      # Merge per Time group
      merged_points <- Dat_test %>%
        dplyr::group_by(Time) %>%
        dplyr::group_modify(~ merge_distance_scaled_rows(.x, sonar_threshold = 20)) %>%
        dplyr::ungroup()
      
      message("✔ Merging complete.")
      head(merged_points)
      
      # --------------------------------------------------
      # 6. Apply to point dataset (safe version)
      # --------------------------------------------------
      
      # Make temporary sf object (does not overwrite x,y in Dat_test)
      Dat_test_sf <- st_as_sf(Dat_test, coords = c("x", "y"), crs = st_crs(r_sf))
      
      # Compute distance to sonar and copy back
      Dat_test$D_to_Son <- as.numeric(st_distance(Dat_test_sf, sonar_origin))
      
      # Drop geometry (no need to touch x,y)
      rm(Dat_test_sf)
      
      # Ensure Sonar_Reading column exists
      if (!"Sonar_Reading" %in% names(Dat_test)) {
        Dat_test$Sonar_Reading <- Dat_test$Nov27_2024
      }
      
      # Merge per Time group
      merged_points <- Dat_test %>%
        dplyr::group_by(Time) %>%
        dplyr::group_modify(~ merge_distance_scaled_rows(.x, sonar_threshold = 20)) %>%
        dplyr::ungroup()
      
      message("✔ Merging complete.")
      head(merged_points)
      
      
      
    }
    }
    
    # Rv4 - Works! for SA3 - but not SA10
    {
      
      # --------------------------------------------------
      # Libraries
      # --------------------------------------------------
      library(terra)
      library(sf)
      library(dplyr)
      
      # --------------------------------------------------
      # 1. Load and preprocess raster
      # --------------------------------------------------
      setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA7_TIFs/SA7_TIFs")
      r_file <- "Oct02,2024,12-38-48.tif"
      
      if (!file.exists(r_file)) stop("Raster file not found.")
      message("✔ Raster file loaded.")
      
      r_rot <- rast(r_file)
      
      if (terra::is.rotated(r_rot)) {
        r <- terra::rectify(r_rot)
        message("✔ Raster was rotated and has been rectified.")
      } else {
        r <- r_rot
        message("✔ Raster was not rotated, using as-is.")
      }
      
      # Convert raster to polygons
      r_poly <- terra::as.polygons(r)
      r_sf   <- sf::st_as_sf(r_poly)
      
      # Keep only valid geometries
      valid_types <- c("POLYGON", "MULTIPOLYGON")
      r_sf <- r_sf[sf::st_geometry_type(r_sf) %in% valid_types, ]
      r_sf <- r_sf[!sf::st_is_empty(r_sf), ]
      message("✔ Raster converted to sf and cleaned.")
      
      # --------------------------------------------------
      # 2. Distance + geometry features
      # --------------------------------------------------
      # Sonar origin = raster center
      sonar_origin <- st_point(c(mean(st_bbox(r_sf)[c("xmin", "xmax")]),
                                 mean(st_bbox(r_sf)[c("ymin", "ymax")]))) |>
        st_sfc(crs = st_crs(r_sf))
      
      # Centroids + distance
      r_sf <- r_sf |>
        dplyr::mutate(
          centroid = st_centroid(geometry),
          D_to_Son = as.numeric(st_distance(centroid, sonar_origin))
        )
      
      # Bounding box dimensions
      get_bbox_dims <- function(geom) {
        bb <- st_bbox(geom)
        width  <- bb["xmax"] - bb["xmin"]
        height <- bb["ymax"] - bb["ymin"]
        aspect_ratio <- ifelse(height == 0, NA, width / height)
        data.frame(width = width, height = height, aspect_ratio = aspect_ratio)
      }
      
      bbox_df <- do.call(rbind, lapply(r_sf$geometry, get_bbox_dims))
      r_sf <- dplyr::bind_cols(r_sf, bbox_df)
      message("✔ Geometry dimensions calculated.")
      
      # --------------------------------------------------
      # 3. Summarize by distance bin
      # --------------------------------------------------
      summary_df <- r_sf %>%
        dplyr::mutate(
          dist_bin = cut(D_to_Son,
                         breaks = seq(0, max(D_to_Son, na.rm = TRUE) + 1, by = 1))
        ) %>%
        dplyr::group_by(dist_bin) %>%
        dplyr::summarize(
          mean_aspect_ratio = mean(aspect_ratio, na.rm = TRUE),
          mean_width = mean(width, na.rm = TRUE),
          n_cells = dplyr::n(),
          .groups = "drop"
        ) %>%
        sf::st_drop_geometry()
      
      message("✔ Summary by distance bin complete.")
      print(summary_df, n = 50)
      
      # --------------------------------------------------
      # 4. Build merge width lookup
      # --------------------------------------------------
      merge_width_lookup <- summary_df %>%
        dplyr::filter(!is.na(dist_bin)) %>%
        dplyr::select(dist_bin, merge_width = mean_width)
      
      merge_width_lookup$lower <- as.numeric(gsub("\\((.*),.*\\]", "\\1", merge_width_lookup$dist_bin))
      merge_width_lookup$upper <- as.numeric(gsub(".*,(.*)\\]", "\\1", merge_width_lookup$dist_bin))
      
      # --------------------------------------------------
      # 5. Merge function
      # --------------------------------------------------
      merge_distance_scaled_rows <- function(df, sonar_threshold) {
        merged_df <- data.frame()
        
        while (nrow(df) > 0) {
          base_row <- df[1, ]
          
          # Match bin
          bin_row <- merge_width_lookup %>%
            dplyr::filter(base_row$D_to_Son > lower & base_row$D_to_Son <= upper)
          
          if (nrow(bin_row) == 0) {
            dynamic_xy_threshold <- 1  # fallback
          } else {
            dynamic_xy_threshold <- bin_row$merge_width[1]
          }
          
          # Similar rows
          similar_rows <- df %>%
            dplyr::filter(
              abs(Sonar_Reading - base_row$Sonar_Reading) < sonar_threshold &
                abs(x - base_row$x) < dynamic_xy_threshold &
                abs(y - base_row$y) < dynamic_xy_threshold
            )
          
          avg_row <- base_row
          
          # Average numerics
          num_cols <- sapply(similar_rows, is.numeric)
          avg_row[names(num_cols)[num_cols]] <- lapply(similar_rows[names(num_cols)[num_cols]], mean, na.rm = TRUE)
          
          # Logical = OR
          logi_cols <- sapply(similar_rows, is.logical)
          avg_row[names(logi_cols)[logi_cols]] <- lapply(similar_rows[names(logi_cols)[logi_cols]], any)
          
          # Character = first
          chr_cols <- sapply(similar_rows, function(x) is.character(x) || is.factor(x))
          avg_row[names(chr_cols)[chr_cols]] <- lapply(similar_rows[names(chr_cols)[chr_cols]], function(x) x[1])
          
          merged_df <- dplyr::bind_rows(merged_df, avg_row)
          
          df <- df[!rownames(df) %in% rownames(similar_rows), ]
        }
        
        return(merged_df)
      }
      
      # --------------------------------------------------
      # 6. Apply to Dat_test
      # --------------------------------------------------
      # Add distance to sonar (uses x,y already in Dat_test)
      Dat_test_sf <- st_as_sf(Dat_test, coords = c("x", "y"), crs = st_crs(r_sf))
      Dat_test$D_to_Son <- as.numeric(st_distance(Dat_test_sf, sonar_origin))
      rm(Dat_test_sf)
      
      # Ensure Sonar_Reading column
      if (!"Sonar_Reading" %in% names(Dat_test)) {
        Dat_test$Sonar_Reading <- Dat_test$Nov27_2024
      }
      
      # Merge by Time
      merged_points <- Dat_test %>%
        dplyr::group_by(Time) %>%
        dplyr::group_modify(~ merge_distance_scaled_rows(.x, sonar_threshold = 20)) %>%
        dplyr::ungroup()
      
      message("✔ Merging complete.")
      head(merged_points)
      
      
    }
    
    # Rv5 - without sonar reading
    {
      
      # --------------------------------------------------
      # Libraries
      # --------------------------------------------------
      library(terra)
      library(sf)
      library(dplyr)
      
      # --------------------------------------------------
      # 1. Load and preprocess raster
      # --------------------------------------------------
      setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA7_TIFs/SA7_TIFs")
      r_file <- "Oct02,2024,12-38-48.tif"
      
      if (!file.exists(r_file)) stop("Raster file not found.")
      message("✔ Raster file loaded.")
      
      r_rot <- rast(r_file)
      
      if (terra::is.rotated(r_rot)) {
        r <- terra::rectify(r_rot)
        message("✔ Raster was rotated and has been rectified.")
      } else {
        r <- r_rot
        message("✔ Raster was not rotated, using as-is.")
      }
      
      # Convert raster to polygons
      r_poly <- terra::as.polygons(r)
      r_sf   <- sf::st_as_sf(r_poly)
      
      # Keep only valid geometries
      valid_types <- c("POLYGON", "MULTIPOLYGON")
      r_sf <- r_sf[sf::st_geometry_type(r_sf) %in% valid_types, ]
      r_sf <- r_sf[!sf::st_is_empty(r_sf), ]
      message("✔ Raster converted to sf and cleaned.")
      
      # --------------------------------------------------
      # 2. Distance + geometry features
      # --------------------------------------------------
      # Sonar origin = raster center
      sonar_origin <- st_point(c(mean(st_bbox(r_sf)[c("xmin", "xmax")]),
                                 mean(st_bbox(r_sf)[c("ymin", "ymax")]))) |>
        st_sfc(crs = st_crs(r_sf))
      
      # Centroids + distance
      r_sf <- r_sf |>
        dplyr::mutate(
          centroid = st_centroid(geometry),
          D_to_Son = as.numeric(st_distance(centroid, sonar_origin))
        )
      
      # Bounding box dimensions
      get_bbox_dims <- function(geom) {
        bb <- st_bbox(geom)
        width  <- bb["xmax"] - bb["xmin"]
        height <- bb["ymax"] - bb["ymin"]
        aspect_ratio <- ifelse(height == 0, NA, width / height)
        data.frame(width = width, height = height, aspect_ratio = aspect_ratio)
      }
      
      bbox_df <- do.call(rbind, lapply(r_sf$geometry, get_bbox_dims))
      r_sf <- dplyr::bind_cols(r_sf, bbox_df)
      message("✔ Geometry dimensions calculated.")
      
      # --------------------------------------------------
      # 3. Summarize by distance bin
      # --------------------------------------------------
      summary_df <- r_sf %>%
        dplyr::mutate(
          dist_bin = cut(D_to_Son,
                         breaks = seq(0, max(D_to_Son, na.rm = TRUE) + 1, by = 1))
        ) %>%
        dplyr::group_by(dist_bin) %>%
        dplyr::summarize(
          mean_aspect_ratio = mean(aspect_ratio, na.rm = TRUE),
          mean_width = mean(width, na.rm = TRUE),
          n_cells = dplyr::n(),
          .groups = "drop"
        ) %>%
        sf::st_drop_geometry()
      
      message("✔ Summary by distance bin complete.")
      print(summary_df, n = 50)
      
      # --------------------------------------------------
      # 4. Build merge width lookup
      # --------------------------------------------------
      merge_width_lookup <- summary_df %>%
        dplyr::filter(!is.na(dist_bin)) %>%
        dplyr::select(dist_bin, merge_width = mean_width)
      
      merge_width_lookup$lower <- as.numeric(gsub("\\((.*),.*\\]", "\\1", merge_width_lookup$dist_bin))
      merge_width_lookup$upper <- as.numeric(gsub(".*,(.*)\\]", "\\1", merge_width_lookup$dist_bin))
      
      # --------------------------------------------------
      # 5. Merge function (no Sonar_Reading)
      # --------------------------------------------------
      merge_distance_scaled_rows <- function(df, sonar_threshold) {
        merged_df <- data.frame()
        
        while (nrow(df) > 0) {
          base_row <- df[1, ]
          
          # Match bin
          bin_row <- merge_width_lookup %>%
            dplyr::filter(base_row$D_to_Son > lower & base_row$D_to_Son <= upper)
          
          if (nrow(bin_row) == 0) {
            dynamic_xy_threshold <- 1  # fallback
          } else {
            dynamic_xy_threshold <- bin_row$merge_width[1]
          }
          
          # Similar rows: now based on D_to_Son and x/y only
          similar_rows <- df %>%
            dplyr::filter(
              abs(D_to_Son - base_row$D_to_Son) < sonar_threshold &
                abs(x - base_row$x) < dynamic_xy_threshold &
                abs(y - base_row$y) < dynamic_xy_threshold
            )
          
          avg_row <- base_row
          
          # Average numerics
          num_cols <- sapply(similar_rows, is.numeric)
          avg_row[names(num_cols)[num_cols]] <- lapply(similar_rows[names(num_cols)[num_cols]], mean, na.rm = TRUE)
          
          # Logical = OR
          logi_cols <- sapply(similar_rows, is.logical)
          avg_row[names(logi_cols)[logi_cols]] <- lapply(similar_rows[names(logi_cols)[logi_cols]], any)
          
          # Character = first
          chr_cols <- sapply(similar_rows, function(x) is.character(x) || is.factor(x))
          avg_row[names(chr_cols)[chr_cols]] <- lapply(similar_rows[names(chr_cols)[chr_cols]], function(x) x[1])
          
          merged_df <- dplyr::bind_rows(merged_df, avg_row)
          
          df <- df[!rownames(df) %in% rownames(similar_rows), ]
        }
        
        return(merged_df)
      }
      
      # --------------------------------------------------
      # 6. Apply to Dat_test
      # --------------------------------------------------
      # Add distance to sonar (uses x,y already in Dat_test)
      Dat_test_sf <- st_as_sf(Dat_test, coords = c("x", "y"), crs = st_crs(r_sf))
      Dat_test$D_to_Son <- as.numeric(st_distance(Dat_test_sf, sonar_origin))
      rm(Dat_test_sf)
      
      # Merge by Time
      merged_points <- Dat_test %>%
        dplyr::group_by(Time) %>%
        dplyr::group_modify(~ merge_distance_scaled_rows(.x, sonar_threshold = 20)) %>%
        dplyr::ungroup()
      
      message("✔ Merging complete.")
      head(merged_points)
      
      
    }
    
    head(merged_points)
    
    # Save
    # SA3
    # setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs/SA3_New_TIFs")
    # write.csv(merged_points, "SA3_Combined_Points_RvSep2025_WIP12.9.25_MergByDist.csv", row.names = FALSE)
    # write.csv(Data, "SA3_Combined_Points_RvSep2025_WIP12.9.25_MergByDist.csv", row.names = FALSE)
    
    # SA10
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs/SA10_SHP_NewSep2025")
    #write.csv(Data, "SA10_Combined_Points_RvSep2025_1_MergByDist.csv", row.names = FALSE)
    
  }
  
  # SA3
  setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs")
  Data <- read.csv("SA3_Combined_Points_RvSep2025_WIP12.9.25_MergByDist_XY.csv")
  head(Data)
  
  # SA10
  setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs/SA10_SHP_NewSep2025")
  Data <- read.csv("SA10_Combined_Points_RvSep2025_1_MergByDist.csv")
  head(Data)
  
  # SA1
  setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA1_TIFs")
  Data <- read.csv("SA1_Points_Rv_2.2_wCurDat.csv")
  head(Data)
  
  # FOV and N in FOV
  {
    
    # Load in FOV
    {
      
      # setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs")
      setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs")
      
      FOV <- st_read("Cam_FOV_Poly_SA7_Rv1.shp")
      st_crs(FOV) <- NA
      
    }
    
    # make Data spatial 
    # Data <- st_as_sf(Data, coords = c("X", "Y"))
    Data <- st_as_sf(Data, coords = c("x", "y"))
    Data
    
    # get test data set to check with
    Data_T <- Data %>%
      filter(Tim_Fxd == 8)
    
    Data_T
    
    # Plot together to check
    # mapview(FOV) + mapview(Data_T)
    
    # Run analysis 
    {
      # Data$In_FOV_Poly <- st_intersects(Data, FOV, sparse = F)
      
      # Perform intersection tests for the left and right FOV polygons
      Data$In_FOV_PolyL <- st_intersects(Data, FOV[FOV$L_or_R == "L", ], sparse = FALSE)
      Data$In_FOV_PolyR <- st_intersects(Data, FOV[FOV$L_or_R == "R", ], sparse = FALSE)
      
      # Create a column that indicates whether the point is in either the left or right FOV
      Data$In_FOV_Either <- Data$In_FOV_PolyL | Data$In_FOV_PolyR
      
      # Check the result
      print(Data)
      summary(Data)
      
      
    }
    
    Data_D <- st_drop_geometry(Data)   # removes geometry, keeps attributes
    head(Data_D)
    
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs/SA3_New_TIFs")
    # write.csv(Data_D, "SA3_Combined_Points_RvSep2025_WIP12.9.25_Merg_FOV.csv", row.names = FALSE)
    
  }
  
  Data # Spatial
  ER_Points <- Data
  ER_Points$Tm_Fxd <- ER_Points$Tim_Fxd
  
  # ID code - Not enough IDs for SA3?
  # Possible unique IDs: 702 
  {
    
    # OLD - SKIP
    # ID code Rv2 - from Load back in data from above and re-do IDs - WIP July 2025 - PICK UP HERE??? - I think above is better
    
    # NEW
    # FROM: 2.9.2 - Main ID Code - **** WIP Pick Up Here **** - once previosu step is done and poitns saved so they can be loaded in! **** SEE ME AUG 2025
    {
      # CRS issue
      # Sort Data - Re run every time to reset
      {
        
        #Dat_OG_S <-st_as_sf(Dat_OG, coords = c("x", "y"))
        
        #ER_Points <- Dat_OG_S
        
        class(ER_Points)
        # ER_Points$Tim_Fxd <- ER_Points$Tm_Fxd
        
        st_crs(ER_Points) <- 27700  # British National Grid (in meters)
        
        head(ER_Points)
        
      }
      
      # Rv2 - 3 meter limit - WORKS!! 
      {
        
        library(sf)
        library(dplyr)
        
        #-----------------------------------------------
        # Parameters
        distance_threshold <- 3  # meters
        #-----------------------------------------------
        
        # Check and report CRS
        if (is.na(st_crs(ER_Points))) {
          cat("⚠️ WARNING: CRS is missing from ER_Points!\n")
          cat("Try assigning a CRS using something like:\n")
          cat("    st_crs(ER_Points) <- 27700  # or 4326, etc.\n")
          stop("CRS is missing! Spatial calculations will fail without it.")
        } else {
          cat("✅ CRS detected: EPSG", st_crs(ER_Points)$epsg, "\n")
        }
        
        # Function to generate unique IDs
        generate_unique_ids <- function(n, existing_ids) {
          all_letters <- c(letters, outer(letters, letters, paste0))
          new_ids <- setdiff(all_letters, existing_ids)
          if (length(new_ids) < n) stop("Not enough unique IDs available.")
          return(new_ids[1:n])
        }
        
        # Initialize Fish_ID column
        ER_Points$Fish_ID <- NA
        
        # Get and check time steps
        time_steps <- sort(unique(ER_Points$Tm_Fxd))
        cat("Time steps found:", time_steps, "\n")
        
        for (i in seq_along(time_steps)) {
          current_time <- time_steps[i]
          current_rows <- ER_Points$Tm_Fxd == current_time
          
          cat("\n📦 Processing time step:", current_time, "\n")
          cat("➤ Points in current time step:", sum(current_rows), "\n")
          
          if (i == 1) {
            # First time step: assign initial IDs
            ER_Points$Fish_ID[current_rows] <- letters[1:sum(current_rows)]
            cat("✅ Assigned initial Fish_IDs\n")
          } else {
            previous_time <- time_steps[i - 1]
            
            previous_sf <- ER_Points %>% filter(Tm_Fxd == previous_time)
            current_sf  <- ER_Points %>% filter(Tm_Fxd == current_time)
            
            # Check geometry validity
            if (!all(st_is_valid(previous_sf))) stop("Invalid geometries in previous time step.")
            if (!all(st_is_valid(current_sf))) stop("Invalid geometries in current time step.")
            
            # Ensure CRS match
            if (st_crs(previous_sf) != st_crs(current_sf)) {
              stop("CRS mismatch between time steps.")
            }
            
            # Find nearest features and distances
            nearest <- st_nearest_feature(current_sf, previous_sf)
            distances <- st_distance(current_sf, previous_sf[nearest, ], by_element = TRUE)
            dist_m <- as.numeric(distances)  # convert to meters (numeric vector)
            
            # Print all distances
            cat("📏 All distances to nearest neighbors (meters):\n")
            print(round(dist_m, 2))
            
            # Summary of distances
            cat("\n📊 Distance summary:\n")
            cat("  ▸ Min:   ", round(min(dist_m), 2), "m\n")
            cat("  ▸ Mean:  ", round(mean(dist_m), 2), "m\n")
            cat("  ▸ Median:", round(median(dist_m), 2), "m\n")
            cat("  ▸ Max:   ", round(max(dist_m), 2), "m\n")
            
            # Apply threshold
            matched_ids <- previous_sf$Fish_ID[nearest]
            matched_ids[dist_m > distance_threshold] <- NA
            
            # Assign matched IDs
            ER_Points$Fish_ID[current_rows] <- matched_ids
            
            matched <- sum(!is.na(matched_ids))
            unmatched <- sum(is.na(matched_ids))
            cat("\n🔗 Matched IDs within", distance_threshold, "m:", matched, "\n")
            cat("🆕 Points needing new IDs:", unmatched, "\n")
            
            # Generate and assign new unique IDs
            existing_ids <- unique(ER_Points$Fish_ID)
            new_ids <- generate_unique_ids(unmatched, existing_ids)
            ER_Points$Fish_ID[current_rows][is.na(matched_ids)] <- new_ids
            cat("✅ Assigned new unique IDs to unmatched points\n")
          }
        }
        
        cat("\n🎉 Finished assigning Fish_IDs.\n")
        cat("Total unique Fish_IDs:", n_distinct(ER_Points$Fish_ID), "\n")
        
        
        
      }
      
    }
    
    # Run sanity check
    {
      
      library(sf)
      library(dplyr)
      
      #-------------------------------------------------
      # Parameters
      distance_threshold <- 3  # meters
      #-------------------------------------------------
      
      # Check CRS
      if (is.na(st_crs(ER_Points))) {
        stop("❌ CRS is missing in ER_Points. Please set it before running checks.")
      }
      
      # Get unique time steps
      time_steps <- sort(unique(ER_Points$Tm_Fxd))
      cat("Found", length(time_steps), "time steps\n")
      
      # Initialize summary table
      check_results <- data.frame(
        Time1 = character(),
        Time2 = character(),
        Total_Points_T1 = integer(),
        Total_Points_T2 = integer(),
        Matches_Within_Threshold = integer(),
        Max_Distance = numeric(),
        Min_Distance = numeric(),
        Mean_Distance = numeric(),
        stringsAsFactors = FALSE
      )
      
      # Loop through consecutive pairs of time steps
      for (i in seq(2, length(time_steps))) {
        t1 <- time_steps[i - 1]
        t2 <- time_steps[i]
        
        sf1 <- ER_Points %>% filter(Tm_Fxd == t1)
        sf2 <- ER_Points %>% filter(Tm_Fxd == t2)
        
        # Ensure valid geometries
        if (!all(st_is_valid(sf1))) stop("Invalid geometries in time step ", t1)
        if (!all(st_is_valid(sf2))) stop("Invalid geometries in time step ", t2)
        
        # Nearest neighbors and distances
        nearest <- st_nearest_feature(sf2, sf1)
        distances <- st_distance(sf2, sf1[nearest, ], by_element = TRUE)
        dist_m <- as.numeric(distances)
        
        # Count matches within threshold
        matches <- sum(dist_m <= distance_threshold)
        
        # Store results
        check_results <- rbind(check_results, data.frame(
          Time1 = as.character(t1),
          Time2 = as.character(t2),
          Total_Points_T1 = nrow(sf1),
          Total_Points_T2 = nrow(sf2),
          Matches_Within_Threshold = matches,
          Max_Distance = max(dist_m),
          Min_Distance = min(dist_m),
          Mean_Distance = mean(dist_m)
        ))
      }
      
      # Print results
      cat("\n📊 Sanity Check Results (per time step pair):\n")
      print(check_results)
      
      # Overall summary
      cat("\n🔍 Overall feasibility check:\n")
      cat("  ▸ Total matches within", distance_threshold, "m:", sum(check_results$Matches_Within_Threshold), "\n")
      cat("  ▸ Average matches per step:", round(mean(check_results$Matches_Within_Threshold), 2), "\n")
      
      
    }
    
    
  }
  
  # ID code with more IDs
  {
    
    library(sf)
    library(dplyr)
    
    #-----------------------------------------------
    # Parameters
    distance_threshold <- 3  # meters
    #-----------------------------------------------
    
    # Check and report CRS
    if (is.na(st_crs(ER_Points))) {
      cat("⚠️ WARNING: CRS is missing from ER_Points!\n")
      cat("Try assigning a CRS using something like:\n")
      cat("    st_crs(ER_Points) <- 27700  # or 4326, etc.\n")
      stop("CRS is missing! Spatial calculations will fail without it.")
    } else {
      cat("✅ CRS detected: EPSG", st_crs(ER_Points)$epsg, "\n")
    }
    
    # Function to generate unique IDs (scales beyond 702)
    generate_unique_ids <- function(n, existing_ids) {
      # 1-letter IDs
      one_letter <- letters
      
      # 2-letter IDs
      two_letter <- as.vector(outer(letters, letters, paste0))
      
      # 3-letter IDs
      three_letter <- as.vector(outer(letters, outer(letters, letters, paste0), paste0))
      
      # Combine all
      all_ids <- c(one_letter, two_letter, three_letter)
      
      # If still not enough, fall back to numeric scheme
      if (length(all_ids) < (n + length(existing_ids))) {
        numeric_ids <- paste0("ID_", seq_len(n * 10))  # big buffer
        all_ids <- c(all_ids, numeric_ids)
      }
      
      # Filter out already-used IDs
      new_ids <- setdiff(all_ids, existing_ids)
      
      if (length(new_ids) < n) stop("Not enough unique IDs available.")
      
      return(new_ids[1:n])
    }
    
    # Initialize Fish_ID column
    ER_Points$Fish_ID <- NA
    
    # Get and check time steps
    time_steps <- sort(unique(ER_Points$Tm_Fxd))
    cat("Time steps found:", time_steps, "\n")
    
    for (i in seq_along(time_steps)) {
      current_time <- time_steps[i]
      current_rows <- ER_Points$Tm_Fxd == current_time
      
      cat("\n📦 Processing time step:", current_time, "\n")
      cat("➤ Points in current time step:", sum(current_rows), "\n")
      
      if (i == 1) {
        # First time step: assign initial IDs
        ER_Points$Fish_ID[current_rows] <- generate_unique_ids(sum(current_rows), character(0))
        cat("✅ Assigned initial Fish_IDs\n")
      } else {
        previous_time <- time_steps[i - 1]
        
        previous_sf <- ER_Points %>% filter(Tm_Fxd == previous_time)
        current_sf  <- ER_Points %>% filter(Tm_Fxd == current_time)
        
        # Check geometry validity
        if (!all(st_is_valid(previous_sf))) stop("Invalid geometries in previous time step.")
        if (!all(st_is_valid(current_sf))) stop("Invalid geometries in current time step.")
        
        # Ensure CRS match
        if (st_crs(previous_sf) != st_crs(current_sf)) {
          stop("CRS mismatch between time steps.")
        }
        
        # Find nearest features and distances
        nearest <- st_nearest_feature(current_sf, previous_sf)
        distances <- st_distance(current_sf, previous_sf[nearest, ], by_element = TRUE)
        dist_m <- as.numeric(distances)  # convert to meters (numeric vector)
        
        # Print all distances
        cat("📏 All distances to nearest neighbors (meters):\n")
        print(round(dist_m, 2))
        
        # Summary of distances
        cat("\n📊 Distance summary:\n")
        cat("  ▸ Min:   ", round(min(dist_m), 2), "m\n")
        cat("  ▸ Mean:  ", round(mean(dist_m), 2), "m\n")
        cat("  ▸ Median:", round(median(dist_m), 2), "m\n")
        cat("  ▸ Max:   ", round(max(dist_m), 2), "m\n")
        
        # Apply threshold
        matched_ids <- previous_sf$Fish_ID[nearest]
        matched_ids[dist_m > distance_threshold] <- NA
        
        # Assign matched IDs
        ER_Points$Fish_ID[current_rows] <- matched_ids
        
        matched <- sum(!is.na(matched_ids))
        unmatched <- sum(is.na(matched_ids))
        cat("\n🔗 Matched IDs within", distance_threshold, "m:", matched, "\n")
        cat("🆕 Points needing new IDs:", unmatched, "\n")
        
        # Generate and assign new unique IDs
        existing_ids <- unique(ER_Points$Fish_ID)
        new_ids <- generate_unique_ids(unmatched, existing_ids)
        ER_Points$Fish_ID[current_rows][is.na(matched_ids)] <- new_ids
        cat("✅ Assigned new unique IDs to unmatched points\n")
      }
    }
    
    cat("\n🎉 Finished assigning Fish_IDs.\n")
    cat("Total unique Fish_IDs:", n_distinct(ER_Points$Fish_ID), "\n")
    
    
    
  }
  # SA3 Total unique Fish_IDs: 1160
  # SA10 Total unique Fish_IDs: 1742 
  
  # Ensure all times are still there
  
  # add video data (not single rows for each Tim_Fxd yet) 
  # OG N_In_Fov_Adj - Needs sorting/ testing - below
  {
    
    head(Data)
    
    # Points/ Sonar data
    combined_shapefile_OG_C <- Data
    
    # Load video data
    # SA3 video data
    {
      
      setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs")
       Data_V <- read.csv("SA3_Vid_Analysis_List_Rv1_DONE.csv")
       head(Data_V)
      
    }
    
    # SA10
    {
      
      setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs")
      Data_V <- read.csv("SA10_Vid_Analysis_List_Rv1_DONE.csv")
      head(Data_V)
      
      # SA10_Vid_Analysis_List_Rv1_DONE
      Data_V$Pictus <- 0
      Data_V$Rubens <- 0
      
    }
    
    # from 2.9 - add on video data 
    {
      
      ## add on video data ##
      # load in video data 
      # SA7 adjusted
      {
        # Video Data
        #setwd("X:/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA7_TIFs/Pre_drift_adjustment")
        #Data <- read.csv("SA7_Points_Rv4_Analysed.csv")
        
        # make only one row for each Tim_Fxd
        Data_V <- Data_V %>% distinct(Tim_Fxd, .keep_all = TRUE)
        head(Data_V)
        # 
        
        # replace NA with 0
        {
          Data_V$Aeglefinus[is.na(Data_V$Aeglefinus)] <- 0
          Data_V$Maenas[is.na(Data_V$Maenas)] <- 0
          Data_V$Pagurus[is.na(Data_V$Pagurus)] <- 0
          Data_V$Platessa[is.na(Data_V$Platessa)] <- 0
          Data_V$Lyra[is.na(Data_V$Lyra)] <- 0
          Data_V$Gurnardus[is.na(Data_V$Gurnardus)] <- 0
          
          Data_V$N_In_FOV <- as.numeric(Data_V$N_In_FOV)
        }
        
      }
      Data_V$Tm_Fxd <- Data_V$Tim_Fxd
      head(Data_V)
      summary(Data_V) # Tim_Fxd only goes to 212
      head(combined_shapefile_OG_C)
      summary(combined_shapefile_OG_C) # Tm_FXd does to 222
      
      
      
      # Merge ER_Points and Data by the 'Tim_Fxd' column
      #combined_shapefile_3_C_M <- merge(combined_shapefile_OG_C, Data_V[, c("Son_Rec_Time_T", "Tm_Fxd", 
       #                                                                    "N_In_FOV", 
       #                                                                    "Maenas", "Pagurus", "Platessa", "Lyra", "Gurnardus", 
       #                                                                    "Aeglefinus", "Visual_Cur_Dir_Deg")], 
       #                                 by = "Tm_Fxd", all.x = TRUE)
      
      # Rv2
      {
        
        # Select only the relevant columns from Data_V
        data_v_sel <- Data_V %>%
          dplyr::select(
            Son_Rec_Time,
            Tm_Fxd,
            N_In_FOV,
            Maenas, Pagurus, Platessa, Lyra, Gurnardus,
            Aeglefinus, Rugosa, Canicula, Pictus, Rubens, Minutus,
            Vis_Cur_Dir
          )
        
        # Merge by Tim_Fxd (keeps all rows in combined_shapefile_OG_C)
        combined_shapefile_3_C_M <- merge(
          combined_shapefile_OG_C,
          data_v_sel,
          by.x = "Tim_Fxd",
          by.y = "Tm_Fxd",
          all.x = TRUE
        )
        
        # Inspect result
        summary(combined_shapefile_3_C_M)
        head(combined_shapefile_3_C_M)
        
        
      }
      
      
      # View
      head(combined_shapefile_3_C_M)
      
      head(combined_shapefile_3_C_M)
      
      summary(combined_shapefile_3_C_M) #
      
      
      
      # create adjusted N-In_FOV - remove species that wouldn't be detected by the sonar
      {
        
        # 3
        combined_shapefile_3_C_M$N_In_FOV_Adj <- combined_shapefile_3_C_M$Pagurus + 
          combined_shapefile_3_C_M$Gurnardus + 
          combined_shapefile_3_C_M$Aeglefinus 
        
        head(combined_shapefile_3_C_M)
        
        
        
      }
      
      
    }
    
    
  }
  
  head(combined_shapefile_3_C_M)
  
  # add current data - WIP
  {
    
    # Load in current data 
    {
      # C:\Users\graem\Documents\PHD\Chpt_4\Arran_Data\ARRAN_Current_Meter_Data
      # setwd("C:/Users/graem/Documents/PHD/Chpt_4/Arran_Data/ARRAN_Current_Meter_Data")
      
      # setwd("X:/PHD/Chpt_4/Arran_Data/ARRAN_Current_Meter_Data")
      
      setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/ARRAN_Current_Meter_Data")
      
      # Current_Data_Arran_Rv2
      Cur_Dat <- read.csv("Current_Data_Arran_Rv2.csv")
      
      head(Cur_Dat)
      
      # Cur_Dat$Time <- paste(Cur_Dat$Hour, Cur_Dat$Min, Cur_Dat$Sec, sep = ":")
      Cur_Dat$Time <- paste(Cur_Dat$Hour, Cur_Dat$Min, sep = ":")
      
      head(Cur_Dat)
      
      Cur_Dat
    }
    
    summary(Cur_Dat)
    
    # Trim current Data to the Deployment
    
    # SA7 is 
    # 24/09/2024
    # 12:39	to 13:29
    {
     # Cur_Dat_SA7 <- Cur_Dat %>%
     #   filter(Day == 24)
      
     # Cur_Dat_SA7 <- Cur_Dat_SA7 %>%
     #   filter(Time >= "12:30" & Time <= "13:40")
      
     # head(Cur_Dat_SA7)
     # Cur_Dat_SA7
    }
    
    # SA3 is 
    # 23/09/2024
    # 13:27 to 14:21
    {
       
      
      Cur_Dat_SA7 <- Cur_Dat %>%
         filter(Day == 23)
      
       Cur_Dat_SA7 <- Cur_Dat_SA7 %>%
         filter(Time >= "13:27" & Time <= "14:21")
      
       head(Cur_Dat_SA7)
       Cur_Dat_SA7
       summary(Cur_Dat_SA7)
       
       
    }
    
    # SA10 is
    # 25/09/2024
    # 09:48 to 10:40
    {
      
      Cur_Dat_SA7 <- Cur_Dat %>%
        filter(Day == 25)
      
      Cur_Dat_SA7 <- Cur_Dat_SA7 %>%
        filter(Time >= "09:48" & Time <= "10:40")
      
      head(Cur_Dat_SA7)
      Cur_Dat_SA7
      summary(Cur_Dat_SA7)
      
    }
    
    # Add one hour to Son_Rec_Time_T and ---- remove seconds ******
    {
      # Convert Son_Rec_Time_T to a time object and add one hour
      Data$Cur_Sync_Tim <- hms(Data$Son_Rec_Time_T) + hours(1)
      head(Data)
      # Data$Cur_Sync_Tim <- format(Data$Cur_Sync_Tim, "%H:%M:%S")
      # head(Data)
      Data$Cur_Sync_Tim <- gsub("(\\d{2})H (\\d{2})M \\d{1,2}S", "\\1:\\2", Data$Cur_Sync_Tim)
      
      head(Data)
      
    }
    
    head(Data)
    head(Cur_Dat_SA7)
    
    # expand the Current Data to fill in the missing times
    {
      Cur_Dat_SA7
      
      Cur_Dat_SA7$Time <- as.POSIXct(Cur_Dat_SA7$Time, format = "%H:%M", tz = "UTC")
      
      Cur_Dat_SA7$Time_Rounded <- round_date(Cur_Dat_SA7$Time, unit = "minute")
      
      # Step 3: Create a sequence of every minute from the minimum to maximum time in Cur_Dat_SA7
      full_time_seq <- seq(min(Cur_Dat_SA7$Time_Rounded), max(Cur_Dat_SA7$Time_Rounded), by = "min")
      
      # Step 4: Expand Cur_Dat_SA7 to include every minute
      Cur_Dat_SA7_expanded <- data.frame(Time_Rounded = full_time_seq)
      
      Cur_Dat_SA7_expanded
      
    }
    
    # Rv3 - works
    {
      
      library(lubridate)  # For date-time manipulation
      library(dplyr)      # For data manipulation
      library(tidyr)      # For filling NAs
      
      # Convert Time to POSIXct format
      Cur_Dat_SA7$Time <- as.POSIXct(Cur_Dat_SA7$Time, format = "%H:%M", tz = "UTC")
      
      # Round the Time to the nearest minute
      Cur_Dat_SA7$Time_Rounded <- round_date(Cur_Dat_SA7$Time, unit = "minute")
      
      # Create a sequence of every minute from the minimum to maximum time in Cur_Dat_SA7
      full_time_seq <- seq(min(Cur_Dat_SA7$Time_Rounded), max(Cur_Dat_SA7$Time_Rounded), by = "min")
      
      # Expand Cur_Dat_SA7 to include every minute, keeping Speed_m.s and Direction_degr
      Cur_Dat_SA7_expanded <- data.frame(Time_Rounded = full_time_seq)
      
      # Merge the expanded time sequence with the original data, filling NA where data is missing
      Cur_Dat_SA7_expanded <- merge(Cur_Dat_SA7_expanded, 
                                    Cur_Dat_SA7[, c("Time_Rounded", "Speed_m.s", "Direction_degr")], 
                                    by = "Time_Rounded", 
                                    all.x = TRUE)
      
      # Fill NAs with the last observation carried forward
      Cur_Dat_SA7_expanded <- Cur_Dat_SA7_expanded %>%
        fill(Speed_m.s, Direction_degr)
      
      # Show the expanded data frame
      Cur_Dat_SA7_expanded
      
      
    }
    
    # // but for times specified in Data$Cur_Sync_Tim
    
    
    Data$Cur_Sync_Tim
    
    head(Data)
    summary(Data)
    
    head(Cur_Dat_SA7_expanded)
    summary(Cur_Dat_SA7_expanded)
    
    
    # attach them together ****************************
    
    # Rv1 - FAIL (might have worked for SA7)
    {
      
      # Convert Cur_Sync_Tim to POSIXct and round to nearest minute
      Data$Cur_Sync_Tim <- as.POSIXct(Data$Cur_Sync_Tim, format = "%H:%M", tz = "UTC")
      Data$Cur_Sync_Tim_Rounded <- round_date(Data$Cur_Sync_Tim, unit = "minute")
      
      # Assuming you have already created Cur_Dat_SA7_expanded as before
      # Now merge the two data frames based on the rounded time
      final_data <- merge(Data, Cur_Dat_SA7_expanded, 
                          by.x = "Cur_Sync_Tim_Rounded", 
                          by.y = "Time_Rounded", 
                          all.x = TRUE)
      
      # Show the final merged data frame
      head(final_data)
      
      
    }
    
    # Rv2 - Gives NAs because of time
    {
      
      library(dplyr)
      library(lubridate)
      
      # 1. Convert Data$Time (format: "Nov27_2024_09_23_25") into POSIXct
      Data$Cur_Sync_Tim <- as.POSIXct(Data$Time, format = "%b%d_%Y_%H_%M_%S", tz = "UTC")
      
      # 2. Round to nearest minute
      Data$Cur_Sync_Tim_Rounded <- lubridate::round_date(Data$Cur_Sync_Tim, unit = "minute")
      
      # 3. Ensure Cur_Dat_SA7_expanded$Time_Rounded is also POSIXct (already is in your case)
      str(Cur_Dat_SA7_expanded$Time_Rounded)
      
      # 4. Merge by rounded times
      final_data <- dplyr::left_join(
        Data,
        Cur_Dat_SA7_expanded,
        by = c("Cur_Sync_Tim_Rounded" = "Time_Rounded")
      )
      
      # 5. Inspect result
      head(final_data)
      summary(final_data)
      
      
    }
    
    # Rv3 - pick up here
    {
      
      library(dplyr)
      
      # Make an index column in Cur_Dat_SA7_expanded that matches Tim_Fxd
      Cur_Dat_SA7_expanded <- Cur_Dat_SA7_expanded %>%
        mutate(Tim_Fxd = row_number())   # 1, 2, 3, ...
      
      # Join Data with Cur_Dat_SA7_expanded by Tim_Fxd
      final_data <- Data %>%
        left_join(Cur_Dat_SA7_expanded, by = "Tim_Fxd")
      
      # If you want to keep coords instead of geometry, drop it
      final_data_nogeo <- final_data %>%
        mutate(x = st_coordinates(geometry)[,1],
               y = st_coordinates(geometry)[,2]) %>%
        st_drop_geometry()
      
      head(final_data_nogeo)
      
      
    }
    
    head(final_data)
    
    
  }
  
  # // Rv2
  {
    
    # Load in current data 
    {
      # C:\Users\graem\Documents\PHD\Chpt_4\Arran_Data\ARRAN_Current_Meter_Data
      # setwd("C:/Users/graem/Documents/PHD/Chpt_4/Arran_Data/ARRAN_Current_Meter_Data")
      
      # setwd("X:/PHD/Chpt_4/Arran_Data/ARRAN_Current_Meter_Data")
      
      setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/ARRAN_Current_Meter_Data")
      
      # Current_Data_Arran_Rv2
      Cur_Dat <- read.csv("Current_Data_Arran_Rv2.csv")
      
      head(Cur_Dat)
      
      # Cur_Dat$Time <- paste(Cur_Dat$Hour, Cur_Dat$Min, Cur_Dat$Sec, sep = ":")
      Cur_Dat$Time <- paste(Cur_Dat$Hour, Cur_Dat$Min, sep = ":")
      
      head(Cur_Dat)
      
      Cur_Dat
    }
    
    summary(Cur_Dat)
    
    # SA3 is 
    # 23/09/2024
    # 13:27 to 14:21
    {
      
      
      Cur_Dat_SA7 <- Cur_Dat %>%
        filter(Day == 24)
      
      Cur_Dat_SA7 <- Cur_Dat_SA7 %>%
        filter(Time >= "12:30" & Time <= "13:40")
      
      head(Cur_Dat_SA7)
      Cur_Dat_SA7
      
      
    }
    
    # SA10
    # 
    
    # Add one hour to Son_Rec_Time_T and ---- remove seconds ******
    {
      # Convert Son_Rec_Time_T to a time object and add one hour
      Data$Cur_Sync_Tim <- hms(Data$Son_Rec_Time_T) + hours(1)
      head(Data)
      # Data$Cur_Sync_Tim <- format(Data$Cur_Sync_Tim, "%H:%M:%S")
      # head(Data)
      Data$Cur_Sync_Tim <- gsub("(\\d{2})H (\\d{2})M \\d{1,2}S", "\\1:\\2", Data$Cur_Sync_Tim)
      
      head(Data)
      
    }
    
    head(Data)
    head(Cur_Dat_SA7)
    
    # expand the Current Data to fill in the missing times
    # Rv3 - works
    {
      
      library(lubridate)  # For date-time manipulation
      library(dplyr)      # For data manipulation
      library(tidyr)      # For filling NAs
      
      # Convert Time to POSIXct format
      Cur_Dat_SA7$Time <- as.POSIXct(Cur_Dat_SA7$Time, format = "%H:%M", tz = "UTC")
      
      # Round the Time to the nearest minute
      Cur_Dat_SA7$Time_Rounded <- round_date(Cur_Dat_SA7$Time, unit = "minute")
      
      # Create a sequence of every minute from the minimum to maximum time in Cur_Dat_SA7
      full_time_seq <- seq(min(Cur_Dat_SA7$Time_Rounded), max(Cur_Dat_SA7$Time_Rounded), by = "min")
      
      # Expand Cur_Dat_SA7 to include every minute, keeping Speed_m.s and Direction_degr
      Cur_Dat_SA7_expanded <- data.frame(Time_Rounded = full_time_seq)
      
      # Merge the expanded time sequence with the original data, filling NA where data is missing
      Cur_Dat_SA7_expanded <- merge(Cur_Dat_SA7_expanded, 
                                    Cur_Dat_SA7[, c("Time_Rounded", "Speed_m.s", "Direction_degr")], 
                                    by = "Time_Rounded", 
                                    all.x = TRUE)
      
      # Fill NAs with the last observation carried forward
      Cur_Dat_SA7_expanded <- Cur_Dat_SA7_expanded %>%
        fill(Speed_m.s, Direction_degr)
      
      # Show the expanded data frame
      Cur_Dat_SA7_expanded
      
      
    }
    
    
    
  }
  
  head(final_data)
  summary(final_data)
  
  # Save
  {
    
    # remove spatiality
    # Data_Save <- st_drop_geometry(final_data)
    # final_data <- Data
    # final_data <- combined_shapefile_3_C_M
    coords <- st_coordinates(final_data)
    
    # Bind them as X/Y columns
    Data_df <- final_data %>%
      st_drop_geometry() %>%
      bind_cols(as.data.frame(coords) %>% rename(X = X, Y = Y))
    
    # Inspect result
    head(Data_df)
    
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs")
    # write.csv(Data_df, "SA3_Combined_Points_RvSep2025_WIP12.9.25_MergByDist_XY.csv", row.names = FALSE)
    # combined_shapefile_3_C_M
    # write.csv(Data_df, "SA3_Combined_Points_RvSep2025_WIP12.9.25_MergByDist_XY_nocur.csv", row.names = FALSE)
    
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs")
    # write.csv(Data_df, "SA10_Combined_Points_RvSep2025_1_MergByDist_XY.csv", row.names = FALSE)
    # write.csv(Data_df, "SA10_Combined_Points_RvSep2025_1_MergByDist_XY_nocur.csv", row.names = FALSE)
    
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA1_TIFs")
    # write.csv(Data_df, "SA1_Combined_Points_RvSep2025_XY.csv", row.names = FALSE)
    
  }
  
  # Load
  
  # SA1
  {
    
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA1_TIFs")
    Data <- read.csv("SA1_Combined_Points_RvSep2025_XY.csv")
    head(Data)
    
  }
  
  # SA3 
  {
  
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs")
  # write.csv(Data_df, "SA3_Combined_Points_RvSep2025_WIP12.9.25_MergByDist_XY.csv", row.names = FALSE)
  # Data <- read.csv("SA3_Combined_Points_RvSep2025_WIP12.9.25_MergByDist_XY.csv")
    Data <- read.csv("SA3_Combined_Points_RvSep2025_WIP12.9.25_MergByDist_XY_nocur.csv")
    summary(Data)
  
  }
  
  # SA7
  {
    
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA7_TIFs/SA7_Neils_Binary/Res_Tests")
    
    Data <- read.csv("SA7_2ndDeRes_13.6cm_Full_Rv3.1_MergedbyDist_Rv2.csv") # Values over 12 removed, arcing accounted for by distance to sonar
    summary(Data)
    
  }
  
  # SA10
  {
    
    setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA10_TIFs")
    Data <- read.csv("SA10_Combined_Points_RvSep2025_1_MergByDist_XY_nocur.csv")
    
  }
  
  
  head(Data)
  summary(Data)
  
  # Making new N_In_FOV_Adj_NEW **** PICK UP HERE
  {
    
    # List of target species (with possible names as seen in your data)
    species_to_sum <- c("Gadus",       # Atlantic cod
                        "Aeglefinus",  # Haddock
                        "Trisopterus", # Poor cod
                        "Gurnardus",   # Gurnard
                        "Pagurus",     # Edible crab
                        "Asterias")    # Common starfish
    
    # Check which of these columns actually exist in your Data
    species_to_sum <- species_to_sum[species_to_sum %in% names(Data)]
    
    # Create the new column as the row sum across those species
    Data$N_In_FOV_Adj_NEW <- rowSums(Data[, species_to_sum], na.rm = TRUE)
    
    # Check the result
    head(Data[, c(species_to_sum, "N_In_FOV_Adj_NEW")])
    
    
  }
  
  
  head(Data)
  summary(Data)
  ER_Points <- Data
  
  # Accuracy testing - 
  {
  
    # RMSE
  {
    
    library(dplyr)
    
    Data <- ER_Points %>%
      mutate(
        # Use Time as your time column
        Tim_Fxd = Time,
        
        # Combine left/right FOV into a single flag
        In_FOV_Either = In_FOV_PolyL | In_FOV_PolyR,
        
        # Define SonFOVUnder directly from FOV flag
        SonFOVUnder = ifelse(In_FOV_Either, 1, 0)
      )
    
    # Step 3: Summarize by Tim_Fxd
    Data_Test_Cond <- Data %>%
      group_by(Tim_Fxd) %>%
      summarize(
        SonFOVUnder = sum(SonFOVUnder, na.rm = TRUE),
        N_In_FOV = first(N_In_FOV)
        # Add N_In_FOV_Adj here if that column exists in your dataset
      ) %>%
      ungroup()
    
    # Step 4: RMSE calculation
    rmse_N_In_FOV <- sqrt(mean((Data_Test_Cond$SonFOVUnder - Data_Test_Cond$N_In_FOV)^2, na.rm = TRUE))
    
    cat("RMSE (N_In_FOV):", rmse_N_In_FOV, "\n")
    
    
  }
  # w NinFOVadjusted OG
  {
    
    library(dplyr)
    
    Data <- ER_Points %>%
      mutate(
        # Use Time as the grouping column
        Tim_Fxd = Time,
        
        # Combine left/right FOV into a single flag
        In_FOV_Either = In_FOV_PolyL | In_FOV_PolyR,
        
        # Prediction: 1 if inside FOV, 0 otherwise
        SonFOVUnder = ifelse(In_FOV_Either, 1, 0)
      )
    
    # If N_In_FOV_Adj is missing, create it as NA
    if (!"N_In_FOV_Adj" %in% names(Data)) {
      Data$N_In_FOV_Adj <- NA
    }
    
    # Step 3: Summarize by Tim_Fxd
    Data_Test_Cond <- Data %>%
      group_by(Tim_Fxd) %>%
      summarize(
        SonFOVUnder = sum(SonFOVUnder, na.rm = TRUE),
        N_In_FOV = first(N_In_FOV),
        N_In_FOV_Adj = first(N_In_FOV_Adj)
      ) %>%
      ungroup()
    
    # Step 4: RMSE calculations
    rmse_N_In_FOV <- sqrt(mean((Data_Test_Cond$SonFOVUnder - Data_Test_Cond$N_In_FOV)^2, na.rm = TRUE))
    rmse_N_In_FOV_Adj <- sqrt(mean((Data_Test_Cond$SonFOVUnder - Data_Test_Cond$N_In_FOV_Adj)^2, na.rm = TRUE))
    
    # Step 5: Print results
    cat("RMSE (N_In_FOV):", rmse_N_In_FOV, "\n")
    cat("RMSE (N_In_FOV_Adj):", rmse_N_In_FOV_Adj, "\n")
    
    
  }
    
  # w NinFOVadjusted New
  {
      
      library(dplyr)
      
      Data <- ER_Points %>%
        mutate(
          # Use Time as the grouping column
          Tim_Fxd = Time,
          
          # Combine left/right FOV into a single flag
          In_FOV_Either = In_FOV_PolyL | In_FOV_PolyR,
          
          # Prediction: 1 if inside FOV, 0 otherwise
          SonFOVUnder = ifelse(In_FOV_Either, 1, 0)
        )
      
      # If N_In_FOV_Adj_NEW is missing, create it as NA
      if (!"N_In_FOV_Adj_NEW" %in% names(Data)) {
        Data$N_In_FOV_Adj_NEW <- NA
      }
      
      # Step 3: Summarize by Tim_Fxd
      Data_Test_Cond <- Data %>%
        group_by(Tim_Fxd) %>%
        summarize(
          SonFOVUnder = sum(SonFOVUnder, na.rm = TRUE),
          N_In_FOV = first(N_In_FOV),
          N_In_FOV_Adj_NEW = first(N_In_FOV_Adj_NEW)
        ) %>%
        ungroup()
      
      # Step 4: RMSE calculations
      rmse_N_In_FOV <- sqrt(mean((Data_Test_Cond$SonFOVUnder - Data_Test_Cond$N_In_FOV)^2, na.rm = TRUE))
      rmse_N_In_FOV_Adj_NEW <- sqrt(mean((Data_Test_Cond$SonFOVUnder - Data_Test_Cond$N_In_FOV_Adj_NEW)^2, na.rm = TRUE))
      
      # Step 5: Print results
      cat("RMSE (N_In_FOV):", rmse_N_In_FOV, "\n")
      cat("RMSE (N_In_FOV_Adj_NEW):", rmse_N_In_FOV_Adj_NEW, "\n")
      
      
    }
    
  }
  
  # SA3
  # RMSE (N_In_FOV): 3.800039
  # RMSE (N_In_FOV_Adj): 1.89658 
  
  # RMSE - adjusting N_in_FOV - What is the best combination?
  # What am I actually trying to do? - PICK UP HERE
  # Rv1 - wrong way round
  {
    
    #OG
    #combined_shapefile_3_C_M$N_In_FOV_Adj <- combined_shapefile_3_C_M$Pagurus + 
    #  combined_shapefile_3_C_M$Gurnardus + 
    #  combined_shapefile_3_C_M$Aeglefinus 
    
    head(Data)
    summary(Data)
    names(Data)
    
    # "Maenas"               "Pagurus"             
    # [16] "Platessa"             "Lyra"                 "Gurnardus"            "Aeglefinus"           "Rugosa"              
    # [21] "Canicula"             "Pictus"               "Rubens"               "Minutus"
    
    
    # Run test
    {
      
      library(dplyr)
      library(purrr)
      
      # Candidate species columns
      species_cols <- c("Maenas", "Pagurus", "Platessa", "Lyra", "Gurnardus", 
                        "Aeglefinus", "Rugosa", "Canicula", "Pictus", "Rubens", "Minutus")
      
      # Function to calculate RMSE for a given subset of species
      calc_rmse <- function(cols, Data) {
        Data_adj <- Data %>%
          mutate(N_In_FOV_Adj = rowSums(across(all_of(cols)), na.rm = TRUE))
        
        Data_Test_Cond <- Data_adj %>%
          group_by(Tim_Fxd) %>%
          summarize(
            SonFOVUnder = sum(SonFOVUnder, na.rm = TRUE),
            N_In_FOV = first(N_In_FOV),
            N_In_FOV_Adj = first(N_In_FOV_Adj)
          ) %>%
          ungroup()
        
        rmse <- sqrt(mean((Data_Test_Cond$SonFOVUnder - Data_Test_Cond$N_In_FOV_Adj)^2, na.rm = TRUE))
        return(rmse)
      }
      
      # Generate all possible non-empty subsets of species
      all_subsets <- unlist(lapply(1:length(species_cols),
                                   function(i) combn(species_cols, i, simplify = FALSE)),
                            recursive = FALSE)
      
      # Compute RMSE for each subset
      results <- map_df(all_subsets, function(cols) {
        rmse <- calc_rmse(cols, Data)
        tibble(
          Species_Used = paste(cols, collapse = " + "),
          RMSE = rmse
        )
      })
      
      # Rank results by RMSE (lowest is best)
      best_results <- results %>%
        arrange(RMSE)
      
      # Show top 10
      head(best_results, 10)
      
      
    }
    
    best_results
    head(best_results, 20)
    
    
  }
  
  # Rv2
  {
    
    library(dplyr)
    library(purrr)
    
    species_cols <- c("Maenas","Pagurus","Platessa","Lyra","Gurnardus",
                      "Aeglefinus","Rugosa","Canicula","Pictus","Rubens","Minutus")
    
    calc_rmse_vs_video <- function(cols, Data) {
      Data_adj <- Data %>%
        mutate(N_In_FOV_Adj = rowSums(across(all_of(cols)), na.rm = TRUE))
      
      agg <- Data_adj %>%
        group_by(Tim_Fxd) %>%
        summarize(
          N_In_FOV_video = first(N_In_FOV),     # assume N_In_FOV is the video ground truth per time
          N_In_FOV_Adj = first(N_In_FOV_Adj)    # summed species for that time
        ) %>%
        ungroup()
      
      sqrt(mean((agg$N_In_FOV_video - agg$N_In_FOV_Adj)^2, na.rm = TRUE))
    }
    
    # generate subsets and compute RMSE
    all_subsets <- unlist(lapply(1:length(species_cols),
                                 function(i) combn(species_cols, i, simplify = FALSE)),
                          recursive = FALSE)
    
    results_vs_video <- map_df(all_subsets, function(cols) {
      tibble(
        Species_Used = paste(cols, collapse = " + "),
        RMSE = calc_rmse_vs_video(cols, Data),
        n_species = length(cols)
      )
    }) %>% arrange(RMSE)
    
    head(results_vs_video, 10)
    
    
  }
  
  # Export top 20 to excel
  {
    
    # setwd("~/PhD/Main_Files/PHD/Chpt_4/Arran_Data/Sonar_TIFs/SA3_TIFs")
    
    library(openxlsx)
    
    # Create a new workbook
    wb <- createWorkbook()
    
    # Add worksheet
    addWorksheet(wb, "Top 20 Results")
    
    # Write data
    writeData(wb, "Top 20 Results", head(best_results, 20))
    
    # Save file
    saveWorkbook(wb, "SA3_AdjustedNinFOV_Test_Results.xlsx", overwrite = TRUE)
    
  }
  
  
  # Plotting and Percentage
  # Accuracy Plot
  {
    
    # Go to: 2.9.2 - Main ID Code - **** WIP Pick Up Here **** - once previosu step is done and poitns saved so they can be loaded in! **** SEE ME AUG 2025
    # rv1 - create FN FP TN TP
    {
      
      library(dplyr)
      library(ggplot2)
      
      # Assuming Data_Test_Cond has Tim_Fxd, SonFOVUnder, and N_In_FOV
      # Aggregate by Tim_Fxd (so each time step has one pair of values)
      plot_data <- Data_Test_Cond %>%
        group_by(Tim_Fxd) %>%
        summarise(
          truth = sum(N_In_FOV, na.rm = TRUE),       # or use max if presence/absence
          prediction = sum(SonFOVUnder, na.rm = TRUE) # same choice here
        )
      
      # Add classification category (optional)
      plot_data <- plot_data %>%
        mutate(class = case_when(
          prediction >= 1 & truth >= 1 ~ "TP",
          prediction == 0 & truth == 0 ~ "TN",
          prediction >= 1 & truth == 0 ~ "FP",
          prediction == 0 & truth >= 1 ~ "FN"
        ))
      
      plot_data
      
      # Plot
      ggplot(plot_data, aes(x = truth, y = prediction, color = class)) +
        geom_point(size = 3, alpha = 0.7) +
        geom_abline(intercept = 0, slope = 1, linetype = "dashed") + # 45° line
        labs(
          x = "Ground Truth (N_In_FOV)",
          y = "Prediction (SonFOVUnder)",
          title = "Prediction vs Ground Truth per Tim_Fxd"
        ) +
        theme_minimal()
      
      
    }
    
    # Rv3
    {
      
      ggplot(plot_data, aes(x = truth, y = prediction, color = class)) +
        geom_count() +
        labs(
          x = "Video Ground Truth",
          y = "Sonar detections",
          title = ""
        ) +
        geom_abline(intercept = 0, slope = 1, linetype = "dashed") +
        scale_size_area(max_size = 6) +
        theme_minimal()
      
      
    }
    
    # Rv4
    {
      
      library(ggplot2)
      
      ggplot(plot_data, aes(x = truth, y = prediction, color = class)) +
        geom_count() +
        labs(
          x = "Video Ground Truth",
          y = "Sonar Detections",
          title = ""
        ) +
        geom_abline(intercept = 0, slope = 1, linetype = "dashed") +
        scale_size_area(max_size = 6) +
        scale_x_continuous(breaks = scales::pretty_breaks(n = 10), labels = scales::number_format(accuracy = 1)) +
        scale_y_continuous(breaks = scales::pretty_breaks(n = 10), labels = scales::number_format(accuracy = 1)) +
        theme_classic(base_size = 14) +
        theme(
          panel.border = element_rect(color = "black", fill = NA, size = 1),
          axis.line = element_line(color = "black")
        )
      
      
    }
    
    # Rv5 - Y axis on 0 to 1 - USE FOR SA3
    {
      
      library(ggplot2)
      
      plot_data
      
      ggplot(plot_data, aes(x = truth, y = prediction, color = class)) +
        geom_count() +
        labs(
          x = "Video Ground Truth",
          y = "Sonar Detections",
          title = "d"
        ) +
        geom_abline(intercept = 0, slope = 1, linetype = "dashed") +
        scale_size_area(max_size = 6) +
        scale_x_continuous(breaks = scales::pretty_breaks(n = 10), labels = scales::number_format(accuracy = 1)) +
        scale_y_continuous(breaks = c(0, 1)) +   # ✅ only 0 and 1
        theme_classic(base_size = 14) +
        theme(
          panel.border = element_rect(color = "black", fill = NA, size = 1),
          axis.line = element_line(color = "black")
        )
      
      
    }
    
    # Rv6 - Automatic Y axis - USE THIS SA10
    {
      
      # Assuming Data_Test_Cond has Tim_Fxd, SonFOVUnder, and N_In_FOV
      # Aggregate by Tim_Fxd (so each time step has one pair of values)
      plot_data <- Data_Test_Cond %>%
        group_by(Tim_Fxd) %>%
        summarise(
          truth = sum(N_In_FOV, na.rm = TRUE),       # or use max if presence/absence
          prediction = sum(SonFOVUnder, na.rm = TRUE) # same choice here
        )
      
      plot_data <- plot_data %>%
        mutate(class = case_when(
          prediction == truth & truth > 0 ~ "TP",   # exact match in counts
          prediction == 0 & truth == 0   ~ "TN",   # both absent
          prediction > truth             ~ "FP",   # predicted too many
          prediction < truth             ~ "FN"    # predicted too few
        ))
      
      
      ggplot(plot_data, aes(x = truth, y = prediction, color = class)) +
        geom_count() +
        labs(
          x = "Video Ground Truth",
          y = "Sonar Detections",
          title = "c"
        ) +
        geom_abline(intercept = 0, slope = 1, linetype = "dashed") +
        scale_size_area(max_size = 6) +
        scale_x_continuous(
          breaks = scales::pretty_breaks(n = 10),
          labels = scales::number_format(accuracy = 1)
        ) +
        scale_y_continuous(
          breaks = scales::pretty_breaks(n = 10),
          labels = scales::number_format(accuracy = 1)   # ✅ whole numbers only, auto range
        ) +
        theme_classic(base_size = 14) +
        theme(
          panel.border = element_rect(color = "black", fill = NA, size = 1),
          axis.line = element_line(color = "black")
        )
      
      
    }
    
    # // but SA7 (Its all about the Y axis)
    {
      
      
      ggplot(plot_data, aes(x = truth, y = prediction, color = class)) +
        geom_count() +
        labs(
          x = "Video Ground Truth",
          y = "Sonar Detections",
          title = "a"
        ) +
        geom_abline(intercept = 0, slope = 1, linetype = "dashed") +
        scale_size_area(max_size = 6) +
        scale_x_continuous(
          breaks = seq(0, max(plot_data$truth, na.rm = TRUE), by = 1)
        ) +
        scale_y_continuous(
          breaks = seq(0, max(plot_data$prediction, na.rm = TRUE), by = 1)  # ✅ only whole numbers, no repeats
        ) +
        theme_classic(base_size = 14) +
        theme(
          panel.border = element_rect(color = "black", fill = NA, size = 1),
          axis.line = element_line(color = "black")
        )
      
      
      
    }
    
  }
  
  # Rv6 - Works 
  {
    
    # --- Load libraries ---
    library(dplyr)
    library(ggplot2)
    
    # --- Step 1: Create N_In_FOV_Adj_NEW from selected species ---
    species_to_sum <- c("Gadus", "Aeglefinus", "Trisopterus", "Gurnardus", "Pagurus", "Asterias")
    
    # Keep only species present in dataset
    species_to_sum <- species_to_sum[species_to_sum %in% names(ER_Points)]
    
    # Create new summed column
    ER_Points <- ER_Points %>%
      mutate(
        N_In_FOV_Adj_NEW = rowSums(across(all_of(species_to_sum)), na.rm = TRUE)
      )
    
    # --- Step 2: Process data by time (Tim_Fxd) and calculate summary metrics ---
    Data <- ER_Points %>%
      mutate(
        Tim_Fxd = Time,
        In_FOV_Either = In_FOV_PolyL | In_FOV_PolyR,
        SonFOVUnder = ifelse(In_FOV_Either, 1, 0)
      )
    
    Data_Test_Cond <- Data %>%
      group_by(Tim_Fxd) %>%
      summarize(
        SonFOVUnder = sum(SonFOVUnder, na.rm = TRUE),
        N_In_FOV = first(N_In_FOV),
        N_In_FOV_Adj_NEW = first(N_In_FOV_Adj_NEW)
      ) %>%
      ungroup()
    
    # --- Step 3: RMSE calculations ---
    rmse_N_In_FOV <- sqrt(mean((Data_Test_Cond$SonFOVUnder - Data_Test_Cond$N_In_FOV)^2, na.rm = TRUE))
    rmse_N_In_FOV_Adj_NEW <- sqrt(mean((Data_Test_Cond$SonFOVUnder - Data_Test_Cond$N_In_FOV_Adj_NEW)^2, na.rm = TRUE))
    
    cat("RMSE (N_In_FOV):", rmse_N_In_FOV, "\n")
    cat("RMSE (N_In_FOV_Adj_NEW):", rmse_N_In_FOV_Adj_NEW, "\n")
    
    # --- Step 4: Create plot data ---
    {
      
      plot_data <- Data_Test_Cond %>%
        group_by(Tim_Fxd) %>%
        summarise(
          truth = sum(N_In_FOV_Adj_NEW, na.rm = TRUE),
          prediction = sum(SonFOVUnder, na.rm = TRUE)
        ) %>%
        mutate(
          class = case_when(
            prediction > truth ~ "FP",  # Sonar overestimates
            prediction == truth & truth > 0 ~ "TP",  # Matches exactly
            prediction < truth & truth > 0 ~ "FN",   # Sonar underestimates
            prediction == 0 & truth == 0 ~ "TN"      # Both zero
          )
        )
      
      
      }
    
    
    # --- Step 5: Plot (matching your previous style: FN red, TP blue) ---
    ggplot(plot_data, aes(x = truth, y = prediction)) +
      geom_count(aes(color = class, fill = class), alpha = 0.8, shape = 21) +
      geom_abline(intercept = 0, slope = 1, linetype = "dashed") +
      scale_size_area(max_size = 8) +
      scale_color_manual(
        values = c(
          "TP" = "#00BFC4",  # cyan/blue
          "FP" = "grey70",   # grey (optional)
          "FN" = "#F8766D",  # red
          "TN" = "black"     # white/neutral
        )
      ) +
      scale_fill_manual(
        values = c(
          "TP" = "#00BFC4",
          "FP" = "grey70",
          "FN" = "#F8766D",
          "TN" = "black"
        )
      ) +
      labs(
        x = "Video Ground Truth ",
        y = "Sonar Detections",
        title = "d",
        color = "Class",
        fill = "Class",
        size = "n"
      ) +
      scale_x_continuous(breaks = seq(0, max(plot_data$truth, na.rm = TRUE), by = 1)) +
      scale_y_continuous(breaks = seq(0, max(plot_data$prediction, na.rm = TRUE), by = 1)) +
      theme_classic(base_size = 14) +
      theme(
        legend.position = "right",
        panel.border = element_rect(color = "black", fill = NA, size = 1),
        axis.line = element_line(color = "black")
      )
    
    
    
   
  }
  
  
  
  # Accuracy percentage
  {
    
    # Percentage of accurate points (on the line)
    accuracy_summary <- plot_data %>%
      mutate(accurate = prediction == truth) %>%   # xact match
      summarise(
        total_points = n(),
        accurate_points = sum(accurate, na.rm = TRUE),
        accuracy_percent = round(100 * accurate_points / total_points, 2)
      )
    
    print(accuracy_summary)
    
    
  }
  
  # Rv2 - NEW
  {
    
    # --- Percentage summary for the new classification ---
    accuracy_summary <- plot_data %>%
      mutate(
        accurate = class == "TP"  # on the 1:1 line
      ) %>%
      summarise(
        total_points = n(),
        accurate_points = sum(accurate, na.rm = TRUE),
        accuracy_percent = round(100 * accurate_points / total_points, 2)
      )
    
    print(accuracy_summary)
    
    # --- Detailed breakdown by class ---
    class_breakdown <- plot_data %>%
      count(class) %>%
      mutate(
        percent = round(100 * n / sum(n), 2)
      )
    
    print(class_breakdown)
    
    
    
  }
  
  # Old N_in_FOV full to confirm
  {
    
    # --- Load libraries ---
    library(dplyr)
    library(ggplot2)
    
    # --- Step 1: Prepare data (no adjusted column this time) ---
    # Assuming ER_Points is already loaded and has N_In_FOV, In_FOV_PolyL, In_FOV_PolyR, Time, etc.
    
    # --- Step 2: Process data by time (Tim_Fxd) and calculate summary metrics ---
    Data <- ER_Points %>%
      mutate(
        Tim_Fxd = Time,
        In_FOV_Either = In_FOV_PolyL | In_FOV_PolyR,
        SonFOVUnder = ifelse(In_FOV_Either, 1, 0)
      )
    
    Data_Test_Cond <- Data %>%
      group_by(Tim_Fxd) %>%
      summarize(
        SonFOVUnder = sum(SonFOVUnder, na.rm = TRUE),
        N_In_FOV = first(N_In_FOV)
      ) %>%
      ungroup()
    
    # --- Step 3: RMSE calculation ---
    rmse_N_In_FOV <- sqrt(mean((Data_Test_Cond$SonFOVUnder - Data_Test_Cond$N_In_FOV)^2, na.rm = TRUE))
    cat("RMSE (N_In_FOV):", rmse_N_In_FOV, "\n")
    
    # --- Step 4: Create plot data ---
    plot_data <- Data_Test_Cond %>%
      group_by(Tim_Fxd) %>%
      summarise(
        truth = sum(N_In_FOV, na.rm = TRUE),
        prediction = sum(SonFOVUnder, na.rm = TRUE)
      ) %>%
      mutate(
        class = case_when(
          prediction > truth ~ "FP",                   # Sonar overestimates
          prediction == truth & truth > 0 ~ "TP",      # Matches exactly
          prediction < truth & truth > 0 ~ "FN",       # Sonar underestimates
          prediction == 0 & truth == 0 ~ "TN"          # Both zero
        )
      )
    
    # --- Step 5: Plot ---
    ggplot(plot_data, aes(x = truth, y = prediction)) +
      geom_count(aes(color = class, fill = class), alpha = 0.8, shape = 21) +
      geom_abline(intercept = 0, slope = 1, linetype = "dashed") +
      scale_size_area(max_size = 8) +
      scale_color_manual(
        values = c(
          "TP" = "#00BFC4",  # cyan/blue
          "FP" = "grey70",   # grey
          "FN" = "#F8766D",  # red
          "TN" = "white"     # white
        )
      ) +
      scale_fill_manual(
        values = c(
          "TP" = "#00BFC4",
          "FP" = "grey70",
          "FN" = "#F8766D",
          "TN" = "white"
        )
      ) +
      labs(
        x = "Video Ground Truth",
        y = "Sonar Detections",
        title = "C",
        color = "Class",
        fill = "Class",
        size = "n"
      ) +
      scale_x_continuous(breaks = seq(0, max(plot_data$truth, na.rm = TRUE), by = 1)) +
      scale_y_continuous(breaks = seq(0, max(plot_data$prediction, na.rm = TRUE), by = 1)) +
      theme_classic(base_size = 14) +
      theme(
        legend.position = "right",
        panel.border = element_rect(color = "black", fill = NA, size = 1),
        axis.line = element_line(color = "black")
      )
    
    # --- Step 6: Accuracy summaries ---
    
    # Overall accuracy (% of true positives)
    accuracy_summary <- plot_data %>%
      mutate(accurate = class == "TP") %>%
      summarise(
        total_points = n(),
        accurate_points = sum(accurate, na.rm = TRUE),
        accuracy_percent = round(100 * accurate_points / total_points, 2)
      )
    
    cat("\nOverall Accuracy:\n")
    print(accuracy_summary)
    
    # Detailed breakdown by class
    class_breakdown <- plot_data %>%
      count(class) %>%
      mutate(percent = round(100 * n / sum(n), 2))
    
    cat("\nClass Breakdown:\n")
    print(class_breakdown)
    
    
  }



  
#
