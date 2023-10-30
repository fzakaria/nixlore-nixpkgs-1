From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Mon, 30 Oct 2023 12:30:10 +0000
Message-ID: <263108.c1785084468@nixpkgs.nixlore.dev>
In-Reply-To: <263108@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#issuecomment-1785084468
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So https://github.com/quarto-dev/quarto-cli/commit/d90a385eaeab6650fa4bfe88a0fa6664a816776a solves the issue, `quarto check` now successfully completes:

```
Quarto 1.4.455

[✓] Checking versions of quarto binary dependencies...
      Pandoc version 3.1.8: OK
      Dart Sass version 1.[6](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6692690013/job/18182374811#step:5:7)9.0: OK
      Deno version 1.3[7](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6692690013/job/18182374811#step:5:8).1: OK

[✓] Checking versions of quarto dependencies......OK

[✓] Checking Quarto installation......OK
      Version: 1.4.455
      Path: /nix/store/f7plgj4wb1mxkbahhvif72zqdx59l6sj-quarto-1.4.455/bin


(|) Checking tools....................
[✓] Checking tools....................OK
      TinyTeX: (not installed)
      Chromium: (not installed)


[✓] Checking LaTeX....................OK
      Tex:  (not detected)


(|) Checking basic markdown render....
[✓] Checking basic markdown render....OK


(|) Checking Python 3 installation....
[✓] Checking Python 3 installation....OK
      Version: 3.11.5
      Path: /nix/store/qgm2hgfpzjbjjnzjj5gmjdivl0kr7isy-python3-3.11.5-env/bin/python3.11
      Jupyter: 5.3.1
      Kernels: python3


(|) Checking Jupyter engine render....[IPKernelApp] WARNING | debugpy_stream undefined, debugging will not be enabled

[✓] Checking Jupyter engine render....OK


(|) Checking R installation...........
[✓] Checking R installation...........OK
      Version: 4.3.1
      Path: /nix/store/jprn72h7cxwv7b5xbhdxw3qk7ck1jgaa-R-4.3.1/lib/R
      LibPaths:
        - /nix/store/vhfqmghwpi6b70jinlrlxi6g[8](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6692690013/job/18182374811#step:5:9)f07zp18-r-boot-1.3-28.1/library
        - /nix/store/hqkjgwskgdzwkjcgpbdl0bkxghv8dhnj-r-class-7.3-22/library
        - /nix/store/v[9](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6692690013/job/18182374811#step:5:10)dpna9bknacyxp09[10](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6692690013/job/18182374811#step:5:11)abr2wq1z5qd5x-r-MASS-7.3-60/library
        - /nix/store/gp0dbsqw527yb91ga4j7hjzy05nhrvpi-r-cluster-2.1.4/library
        - /nix/store/b926048c5kln424j00m2wx4rnzc08w8b-r-codetools-0.2-19/library
        - /nix/store/6nyb2g7b3swvwqnf6g2ybsdggkjx8x44-r-foreign-0.8-84/library
        - /nix/store/i3s79p52lzbsfs6qbpaiawrdfd6s0930-r-KernSmooth-2.23-22/library
        - /nix/store/ksznlqk196w5ykzc2p10nsqbg69pdg0g-r-lattice-0.21-8/library
        - /nix/store/10kawrj30ra4594zs6vs3958w8n9vcbx-r-Matrix-1.6-0/library
        - /nix/store/j3i3b92i29mn2vmbp93wrk8ikzy68gn0-r-mgcv-1.9-0/library
        - /nix/store/v7bvkysgn7hcmiy4l9w4rrhfjd563jvp-r-nlme-3.1-163/library
        - /nix/store/j8lbf4i82d5ljjkyqvl9zzw72z3z5h6k-r-nnet-7.3-19/library
        - /nix/store/1mfiss5qldksi2xwc23y5798ilppviaw-r-rpart-4.1.19/library
        - /nix/store/jbmcsbx00anwzs0707kba7kkqw85j525-r-spatial-7.3-17/library
        - /nix/store/lqbirjvxvyzpfnrpj293shds5yn67b9y-r-survival-3.5-5/library
        - /nix/store/k1swsm7nkkw0kxfibsnxg9dgb7kdyfvs-r-rmarkdown-2.23/library
        - /nix/store/pmmgp5fwc3v8l5kxa78x82lc0k5w33q7-r-bslib-0.5.0/library
        - /nix/store/91qm32j6qwc53qy70q71r1r97b6w4d40-r-base64enc-0.1-3/library
        - /nix/store/4zfm4y0kc9iqi1h6aasx4rbq1jxqx6fm-r-cachem-1.0.8/library
        - /nix/store/gc6n64197hh24fgi1x922crswmvgvpp5-r-fastmap-1.1.1/library
        - /nix/store/7l7gc8n5brf92r34pxiia56amldaqaa2-r-rlang-1.1.1/library
        - /nix/store/3fn0arljy5vkhwyl3kpyhzmrwf3cq8s0-r-htmltools-0.5.5/library
        - /nix/store/n1aknzwj62gd3hjd3mkj5iacl7jvj89s-r-digest-0.6.33/library
        - /nix/store/wcmqsyv27w3amc6yd8kjbvci7ica2987-r-ellipsis-0.3.2/library
        - /nix/store/dzsg7az90q0hdh459yfcvrc0wy7126kj-r-jquerylib-0.1.4/library
        - /nix/store/fhr6szjma35fyk4n551yk33x4jdhmvlj-r-jsonlite-1.8.7/library
        - /nix/store/9l1xd3p9vfz7vfari0kfgbz8a5axcaar-r-memoise-2.0.1/library
        - /nix/store/d3k7ly7l0lzqs2pgjdzci8nw8a9ilrpy-r-mime-0.12/library
        - /nix/store/8s97zk62s326qbjnaj916c6xymlq4v88-r-sass-0.4.7/library
        - /nix/store/0gafjkls5mz1vkcbrfi82z5cdbichy0x-r-fs-1.6.3/library
        - /nix/store/jzsznj405iq8bn53mjr0l0hw240bn246-r-R6-2.5.1/library
        - /nix/store/gacbd3pf3g5d1pbqrvlzq29mrbxfc1zc-r-rappdirs-0.3.3/library
        - /nix/store/821bl8yqwr0vsg931lq9q4fqc82a9b2g-r-evaluate-0.21/library
        - /nix/store/yqq67kvcd64wqmczgib7afwsrdxrl01j-r-fontawesome-0.5.1/library
        - /nix/store/2qv1x0sdp8hqgh5cp2lyb97b56xp5345-r-knitr-1.43/library
        - /nix/store/jvzcqrq82m9bw65za4md442nw18m8w8v-r-highr-0.10/library
        - /nix/store/cch4ghxx4rccw5yiidds3vfw8370j4qc-r-xfun-0.40/library
        - /nix/store/yd4pxklhwg3vwm98zywvy4wbsvjpgyyz-r-yaml-2.3.7/library
        - /nix/store/gr22wd28b24zgsrn7qqj0084v45jjkcl-r-stringr-1.5.0/library
        - /nix/store/08cxkd2aspwsi3grv56gpzsgczdl32zj-r-cli-3.6.1/library
        - /nix/store/91w0rm0jl3hsxp64k3rx0cbkzcnp2jc1-r-glue-1.6.2/library
        - /nix/store/b2rxbaajkr[11](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6692690013/job/18182374811#step:5:12)22yrjrdryqcil0d2g9az-r-lifecycle-1.0.3/library
        - /nix/store/m0h0v5iahzwf768b1mb0irg6crdzaawl-r-magrittr-2.0.3/library
        - /nix/store/nl8rd62vcww0gv5c63zzs73nhrsh31gi-r-stringi-1.7.[12](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6692690013/job/18182374811#step:5:13)/library
        - /nix/store/q8n02i00k697zfm0jirv8r5xbvwlzizh-r-vctrs-0.6.3/library
        - /nix/store/ckik0pqvvylbb5jwkqm7pcr9159xrk86-r-tinytex-0.46/library
        - /nix/store/98dxd2azlr8y4dix0zs6rb3bvs74cyv0-r-quarto-1.2/library
        - /nix/store/l5wcs9k78yi01hcdjr9nh8iyd1v34qm7-r-later-1.3.1/library
        - /nix/store/9y399bhwrv5dnnpn53cpraf896fr1fpd-r-Rcpp-1.0.11/library
        - /nix/store/0xrczxzx39cwv371yg0qllgclh2c59s1-r-processx-3.8.2/library
        - /nix/store/ii3n8bdshwm0ndxhz8rc1k2f3ys24r2m-r-ps-1.7.5/library
        - /nix/store/ahv4mpml3j3ig9wajs43myhbwvqp3m66-r-rsconnect-1.0.1/library
        - /nix/store/blamajh58iw375pw63qw4dr6709mvbq8-r-curl-5.0.1/library
        - /nix/store/4hw40pz3i58hipp71c5k4pgyppdmc3zx-r-openssl-2.1.0/library
        - /nix/store/fnvbh75cjm1ih51f3cn3isb50gh1clgw-r-askpass-1.1/library
        - /nix/store/7kqhf1h5haviiwvzd8by0qlwbzs8zfwf-r-sys-3.4.2/library
        - /nix/store/d1wirs4zkgh2j64506s4v5d9vk3wqpkf-r-packrat-0.9.1/library
        - /nix/store/4p8lmsr74gm0yr47f7x4cy9rc0gbkmsm-r-renv-1.0.0/library
        - /nix/store/dx9nhlarghcgi44g5axs40g68fqicv6k-r-rstudioapi-0.15.0/library
        - /nix/store/jprn72h7cxwv7b5xbhdxw3qk7ck1jgaa-R-4.3.1/lib/R/library
      knitr: 1.43
      rmarkdown: 2.[23](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6692690013/job/18182374811#step:5:24)


(|) Checking Knitr engine render......
[✓] Checking Knitr engine render......OK
```
