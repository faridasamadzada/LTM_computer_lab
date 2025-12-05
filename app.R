library(shiny)
library(tidyverse)
library(shinythemes)
library(plotly)
library(DT)










ui <- shinyUI(fluidPage(theme = shinytheme("flatly"),
                        
                        titlePanel("Let's Talk Microbiome: Computer Lab "),
                        navbarPage("Start here",
                                   tabPanel(icon("home"),
                                            p("Welcome to the Microbiome Computer Lab!",  style="font-size: 24px"),
                                            br(),
                                            p("Some terminology that might be helpful for completing this lab:",  style="font-size: 22px"),
                                            p(HTML("<strong>Alpha diversity</strong>: average species diversity in a sample"),  style="font-size: 20px"),
                                            p(HTML("<strong>Bray-Curtis dissimilarity</strong>: dissimilarity in species composition between two different samples"),  style="font-size: 20px"),
                                            p(HTML("<strong>Foregut fermenting</strong>: gut structure, where fermentation happens in a specialized fermentation chamber before the stomach. More effective at digesting cellulose."),  style="font-size: 20px"),
                                            p(HTML("<strong>Hindgut fermenting</strong>: gut structure, where cecum and large intestine are the main sites of fermentation. Less effective at digesting cellulose."),  style="font-size: 20px"),
                                            p(HTML("<strong>Simple gut morphology</strong> : No specialized compartment for fermentation. Can't digest cellulose. "),  style="font-size: 20px"),
                                            img(src = "boxplot.png", width = "1248px", height = "702px") ),
                                           
                                   tabPanel("Introduction",
                                            fluidRow(column(width=2),
                                                     column(
                                                       img(src = "study_wf.png", width = "960px", height = "540px"),
                                                       width=8,style="background-color:white;border-radius: 10px")
                                            ), 
                                            br() ), 
                                   tabPanel("Dataset overview",
                                            p("Let's take a look at our dataset. The data is presented in a table.",  style="font-size: 20px"),
                                            p("It is useful to first look at the data this way, as it helps us understand our data structure better.",  style="font-size: 20px"),
                                            p("We can use this table to count the total number of samples and see what other information is available.",  style="font-size: 20px"),
                                            br(),
                                            br(),
                                            DTOutput("mytable"),
                                            br(),
                                            br(),
                                            p(strong("Question 1: How many samples are there in total?"), style="text-align:justify;color:white;background-color:purple;padding:15px; font-size: 20px; border-radius:10px"),
                                            br(),
                                            p(strong("Question 2: Use the search functionality to look up a 'Red Panda'. What type of diet does the red panda have? What type of gut morphology?"), style="text-align:justify;color:white;background-color:purple;padding:15px; font-size: 20px; border-radius:10px")),
                                   
                                   tabPanel("Dataset visualization",
                                            p("Another way to understand the data is through visualizations.",  style="font-size: 20px"),
                                            p("For example, we can make a bar graph, by counting the number of samples in each category and plotting the counts on the graph.",  style="font-size: 20px"),
                                            br(),
                                            p("Start by selecting the category you are interested in.",  style="font-size: 20px"),
                                            p("Tips: hover over the bars to get more information about each group.",  style="font-size: 20px"),
                                            br(),
                                            radioButtons("typeM",
                                                         label = "Select category you want to analyze:",
                                                         choices = c("Diet" = "diet", "Gut morphology" = "Gut morphology"),
                                                         selected = "diet"),
                                            plotlyOutput("plotM"),
                                            p(strong("Question 3: How many omnivores are present in the dataset?"), style="text-align:justify;color:white;background-color:purple;padding:15px; font-size: 20px; border-radius:10px"),
                                            br(),
                                            p(strong("Question 4: What is the most common gut morphology type in the dataset?"), style="text-align:justify;color:white;background-color:purple;padding:15px; font-size: 20px; border-radius:10px"),
                                            br()),
                                   
                                   tabPanel("Analysis 1",
                                            
                                            fluidRow(column(width=2),
                                                     column(
                                                       h4(p("Alpha diversity",style="color:black;text-align:center")),
                                                       width=8,style="background-color:lavender;border-radius: 10px")),
                                            br(),
                                            fluidRow(column(width=2, icon("magnifying-glass-chart","fa-5x"),align="center"),
                                                     column(
                                                       p("Now let's try using some data visualization tools to compare alpha-diversity levels between different groups.",  style="font-size: 20px"),
                                                       br(), 
                                                       radioButtons("type",
                                                                    label = "Select the category you want to analyze:",
                                                                    choices = c("Diet" = "diet", "Gut morphology" = "Gut morphology"),
                                                                    selected = "diet"
                                                       ),
                                                       br(),
                                                       plotlyOutput("plot1"),
                                                       p(strong("Question 5: Which diet category is associated with the highest alpha-diversity?"), style="text-align:justify;color:white;background-color:purple;padding:15px; font-size: 20px; border-radius:10px"),
                                                       br(),
                                                       p(strong("Question 6: Find the outlier sample in the 'Simple' gut morphology category. What is the alpha-diversity value of this sample? Now, go back to the table in 'Data overview' - use the search functionality to find the name of the animal whose alpha-diversity matches this value."), style="text-align:justify;color:white;background-color:purple;padding:15px; font-size: 20px; border-radius:10px"),
                                                       br(),
                                                       width = 8)                                                                              )   ),
                                   tabPanel("Analysis 2",
                                            
                                            fluidRow(column(width=2),
                                                     column(
                                                       h4(p("Bray-Curtis Dissimilarity",style="color:black;text-align:center")),
                                                       width=8,style="background-color:lavender;border-radius: 10px")),
                                            br(),
                                            fluidRow(column(width=2, icon("magnifying-glass-chart","fa-5x"),align="center"),
                                                     column(
                                                       p("Next, let's understand how similar or different the animal microbiomes are from each other. For that, we will use an approach called PCA.",  style="font-size: 20px"),
                                                       p("Remember: the more similar the points are to each other, the closer they will appear on the graph.",  style="font-size: 20px"),
                                                       br(),
                                                       br(), 
                                                       radioButtons("type2",
                                                                    label = "Select the category you want to analyze:",
                                                                    choices = c("Diet" = "diet", "Gut morphology" = "Gut morphology", "Habitat" = "Habitat"),
                                                                    selected = "diet"
                                                       ),
                                                       radioButtons("type3",
                                                                    label = "How do you want to display the points?",
                                                                    choices = c("Colour" = "Colour", "Shape" = "Shape"),
                                                                    selected = "Colour"
                                                       ),
                                                       br(),
                                                       plotlyOutput("plot2"),
                                                       br(),
                                                       p("Think of the scenarios when it would make sense to use shapes rather than colours.",  style="font-size: 20px"),
                                                       p("Which option do you prefer?",  style="font-size: 20px"),
                                                       br(),
                                                       p(strong("Question 7: Look at the data grouping, when selecting different metadata categories. What do you notice? Write down your observations."), style="text-align:justify;color:white;background-color:purple;padding:15px; font-size: 20px; border-radius:10px"),
                                                       br(),
                                                       width = 8)   ) ),
                                   tabPanel("Conclusion",
                                            fluidRow(column(width=2),
                                                     column( 
                                                       p("Awesome! You have now completed the Microbiome Computer Lab.",  style="font-size: 20px"),
                                                       br(),
                                                       h4(p("Save you answers to the questions you encountered throughout this tutorial (you will need them later to win some prizes!).",  style="font-size: 20px")),
                                                       br(),
                                                       h4(p("We hope you enjoyed this lab and had fun learning about the microbiome! ",  style="font-size: 20px")),
                                                       br(),
                                                       br(),
                                                       br(),
                                                       br(),
                                                       br(),
                                                       br(),
                                                       br(),
                                                       br(),
                                                       br(),
                                                       br(),
                                                       br(),
                                                       br(),
                                                       h4(p("Dataset source: Galan, M., Razzauti, M., Bard, E., Bernard, M., Brouat, C., Charbonnel, N., ... & Cosson, J. F. (2016). 16S rRNA amplicon sequencing for epidemiological surveys of bacteria in wildlife. MSystems, 1(4), 10-1128. ",  style="font-size: 20px")),
                                                       br(),
                                                       width=12,style="background-color:white;border-radius: 10px")
                                            ), 
                                            br() ), )) ) 


server <- function(input,output) {
  
  df <- read_tsv("./animal_metadata_alpha_beta_div.txt") %>% mutate(alpha_diversity = round(shannon_entropy, 2)) %>% select(-Axis.1, -Axis.2, -shannon_entropy)
  
  
  output$mytable <- DT::renderDT(df,  options = list(scrollX = TRUE),
                                 rownames = FALSE)
  
  
  
  
  output$plot1<-renderPlotly({
    
    req(input$type)
    df <- read_tsv("./animal_metadata_alpha_beta_div.txt")
    
    if (input$type == "diet") {
      shannon_plot <-   df %>% ggplot(aes(x = Diet, y = shannon_entropy, color = Diet)) + 
        geom_boxplot() + theme_minimal() + ylab("Alpha diversity [Shannon index]") + 
        scale_color_manual(values=c("#6A3D9A", "#4DAF4A", "#EFC000FF"))
      
      ggplotly(shannon_plot,   height = 400, width = 600) %>% 
        layout(xaxis = list(title = "", tickangle = -45)) %>% 
        partial_bundle()
      
    } else if (input$type == "Gut morphology"){
      shannon_plot <- df %>%  ggplot(aes(x = `Gut morphology`, y = shannon_entropy, color = `Gut morphology`)) + 
        geom_boxplot() + theme_minimal() + ylab("Alpha diversity [Shannon index]")  + 
        scale_color_manual(values=c("#0C8EF4", "#FA7305", "#D3045D"))
      
      
      ggplotly(shannon_plot,   height = 400, width = 600) %>% 
        layout(xaxis = list(title = "", tickangle = -45)) %>% 
        partial_bundle()
    }  
    
  })
  output$plot2<-renderPlotly({
    
    req(input$type2)
    req(input$type3)
    df <- read_tsv("./animal_metadata_alpha_beta_div.txt")
    
    if (input$type2 == "diet" && input$type3 == "Colour") {
      bray_plot <-   ggplot(data = df, aes(x = Axis.1, y = Axis.2, color = Diet)) + 
        geom_point(size = 2.5, alpha = 1, pch = 19) +
        theme_classic() +
        xlab("Axis 1") + ylab("Axis 2") + 
        scale_color_manual(values=c("#6A3D9A", "#4DAF4A", "#EFC000FF"))
      
      ggplotly(bray_plot,   height = 400, width = 600) %>% 
        partial_bundle()
      
    } else if (input$type2 == "diet" && input$type3 == "Shape" ){
      bray_plot <-   ggplot(data = df, aes(x = Axis.1, y = Axis.2, shape= Diet)) + 
        geom_point(size = 2.5, alpha = 1) +
        theme_classic() +
        xlab("Axis 1") + ylab("Axis 2")  +
        scale_shape_manual(values=c(17, 8, 5))
      
      ggplotly(bray_plot,   height = 400, width = 600) %>% 
        partial_bundle()
      
    } else if (input$type2 == "Gut morphology" && input$type3 == "Colour"){
      bray_plot <-   ggplot(data = df, aes(x = Axis.1, y = Axis.2, color = `Gut morphology`)) + 
        geom_point(size = 2.5, alpha = 1, pch = 19) +
        theme_classic() +
        xlab("Axis 1") + ylab("Axis 2") + 
        scale_color_manual(values=c("#0C8EF4", "#FA7305", "#D3045D"))
      
      
      ggplotly(bray_plot,  height = 400, width = 600) %>% 
        partial_bundle()
      
    } else if (input$type2 == "Gut morphology" && input$type3 == "Shape"){
      bray_plot <-   ggplot(data = df, aes(x = Axis.1, y = Axis.2, shape = `Gut morphology`)) + 
        geom_point(size = 2.5, alpha = 1) +
        theme_classic() +
        xlab("Axis 1") + ylab("Axis 2") +
        scale_shape_manual(values=c(1, 6, 0))
      
      
      ggplotly(bray_plot,  height = 400, width = 600) %>% 
        partial_bundle()
      
      
    }   else if (input$type2 == "Habitat" && input$type3 == "Colour"){
      bray_plot <-   ggplot(data = df, aes(x = Axis.1, y = Axis.2, color = Habitat)) + 
        geom_point(size = 2.5, alpha = 1, pch = 19) +
        theme_classic() +
        xlab("Axis 1") + ylab("Axis 2") + 
        scale_color_manual(values=c("#C9CDC8", "#042E60", "#C2B280", "#D3045D", "#228B22", "#93C572"))
      
      ggplotly(bray_plot,   height = 400, width = 600) %>% 
        partial_bundle()
      
    }     else if (input$type2 == "Habitat" && input$type3 == "Shape"){
      bray_plot <-   ggplot(data = df, aes(x = Axis.1, y = Axis.2, shape = Habitat)) + 
        geom_point(size = 2.5, alpha = 0.7) +
        theme_classic() +
        xlab("Axis 1") + ylab("Axis 2") +
        scale_shape_manual(values=c(1, 6, 0, 17, 8, 5))
      
      ggplotly(bray_plot,   height = 400, width = 600) %>% 
        partial_bundle()
    }    
    
  })
  output$plotM<-renderPlotly({
    
    req(input$typeM)
    df <- read_tsv("./animal_metadata_alpha_beta_div.txt")
    if (input$typeM == "diet") {
      metadata_plot <-   df %>% ggplot(aes(x = Diet, fill = Diet)) + geom_bar() + theme_bw() + ylab("Number of samples") + 
        scale_fill_manual(values=c("#6A3D9A", "#4DAF4A", "#EFC000FF"))
      
      ggplotly(metadata_plot ,   height = 400, width = 600) %>% 
        layout(xaxis = list(title = "", tickangle = -45)) %>% 
        partial_bundle()
    } else {
      metadata_plot <-   df %>% ggplot(aes(x = `Gut morphology`, fill = `Gut morphology`)) + geom_bar() + theme_bw() + ylab("Number of samples") + 
        scale_fill_manual(values=c("#0C8EF4", "#FA7305", "#D3045D"))
      
      
      ggplotly(metadata_plot ,   height = 400, width = 600) %>% 
        layout(xaxis = list(title = "", tickangle = -45)) %>% 
        partial_bundle()
    }
    
  })
  
}


shinyApp(ui, server)