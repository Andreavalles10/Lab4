# Load library
library(ggplot2)

# Load dataset
data("iris")

# Create plot
violin_plot <- ggplot(iris, aes(x = Species, y = Petal.Length, fill = Species)) +
  
  geom_violin(trim = FALSE, alpha = 0.6, color = "black") +
  geom_jitter(width = 0.15, size = 1.8, alpha = 0.5, color = "black") +
  stat_summary(fun = mean, geom = "point", shape = 23, size = 3, fill = "red") +
  scale_fill_manual(values = c(
    "setosa" = "#FF8C00",
    "versicolor" = "darkblue",
    "virginica" = "#006400"
  )) +
  labs(
    title = "Distribution of Petal Length by Species",
    x = "Species",
    y = "Petal Length"
  ) +
  theme_gray(base_family = "Arial") +
  theme(
    plot.title = element_text(hjust = 0.5, size = 16, face = "bold", family = "Arial"),
    axis.title = element_text(size = 14, family = "Arial"),
    axis.text = element_text(size = 12, family = "Arial"),
    legend.position = "none"
  )

# Print plot
print(violin_plot)

# Save plot
ggsave("violin_plot_no_boxplot.png", plot = violin_plot, width = 8, height = 6)


