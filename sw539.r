library("here")

##DATA <- readRDS(here(""))
DATA <- data.frame(X=sample(1:100,30),Y=rpois(30,5))

for( IDX in 1:4 ) {
    png(filename=here(sprintf("sw539-X%i.png",IDX)),width=1200*IDX,height=800*IDX,bg="white",res=72*IDX)
    plot( Y ~ X, data=DATA[order(DATA$X),], type="s" )
    dev.off()
}
