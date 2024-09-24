From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors when loading RCDT provided by rPackages.RCDT
Date: Tue, 24 Sep 2024 20:30:23 +0000
Message-ID: <344213.c2372316797@nixpkgs.nixlore.dev>
In-Reply-To: <344213@nixpkgs.nixlore.dev>
References: <344213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344213#issuecomment-2372316797
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce on x86_64-linux. I could run the [first example from the vignette](https://cran.r-project.org/web/packages/RCDT/vignettes/the-RCDT-package.html) just fine. Could it be an mac issue?


```
> sessionInfo()
R version 4.4.1 (2024-06-14)
Platform: x86_64-pc-linux-gnu
Running under: NixOS 24.11 (Vicuna)

Matrix products: default
BLAS/LAPACK: /nix/store/bgl9cw31jlh61vq5mabpzf62lqc5bv31-blas-3/lib/libblas.so.3;  LAPACK version 3.12.0

locale:
 [1] LC_CTYPE=en_US.UTF-8       LC_NUMERIC=C              
 [3] LC_TIME=hu_HU.UTF-8        LC_COLLATE=en_US.UTF-8    
 [5] LC_MONETARY=hu_HU.UTF-8    LC_MESSAGES=en_US.UTF-8   
 [7] LC_PAPER=hu_HU.UTF-8       LC_NAME=C                 
 [9] LC_ADDRESS=C               LC_TELEPHONE=C            
[11] LC_MEASUREMENT=hu_HU.UTF-8 LC_IDENTIFICATION=C       

time zone: Europe/Brussels
tzcode source: system (glibc)

attached base packages:
[1] stats     graphics  grDevices utils     datasets  methods   base     

other attached packages:
[1] RCDT_1.3.0

loaded via a namespace (and not attached):
 [1] digest_0.6.36        rgl_1.3.1            R6_2.5.1            
 [4] base64enc_0.1-3      fastmap_1.2.0        xfun_0.47           
 [7] gtools_3.9.5         magrittr_2.0.3       KernSmooth_2.23-24  
[10] knitr_1.48           htmltools_0.5.8.1    cli_3.6.3           
[13] bitops_1.0-8         scatterplot3d_0.3-44 caTools_1.18.2      
[16] Rvcg_0.23            colorsGen_1.0.0      Polychrome_1.5.1    
[19] compiler_4.4.1       tools_4.4.1          Rcpp_1.0.13         
[22] gplots_3.1.3.1       colorspace_2.1-1     jsonlite_1.8.8      
[25] rlang_1.1.4          htmlwidgets_1.6.4   
```
