#R course for beginners
#week 1
#Ori Jackont
#323103788
#### ASSIGMENT WEEK 1####
# 1. Insert
Number_of_subject=c(1,2,3,4,5,6)
Gender=c("Male","Male","Female","Male","Female", "Male")
Age=c(16,18,26,38,22,24)
Depression=c(1,0,1,0,0,0)
# 2.Join
df=data.frame(Number_of_subject,Gender,Age,Depression)
#3.convert
df$Gender=factor(df$Gender)
df$Depression = factor(df$Depression, levels = c(0, 1), labels = c("No", "Yes"))
#4.classify
for(i in 1:nrow(df))
{
  if(df$Age[i]>mean(df$Age))
    df$is_old[i]="old"
  else
    df$is_old[i]="young"
}
# 5.Save
write.csv(df, file='Week_1_Ori_Jackont.csv')

