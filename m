From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-12-20
Date: Sun, 07 Jan 2024 13:47:10 +0000
Message-ID: <275620.c1880064723@nixpkgs.nixlore.dev>
In-Reply-To: <275620@nixpkgs.nixlore.dev>
References: <275620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275620#issuecomment-1880064723
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked most (about 310) failing build logs (skipping python, kernels and haskell, one per attribute (single system representative)), these are the failures that look caused by libxml2 bump:

- [ ] [`gtkpod` x86_64-linux](https://hydra.nixos.org/build/245395608/nixlog/4)
- [x] [`libosinfo` x86_64-darwin](https://hydra.nixos.org/build/245386492/nixlog/4)
- [ ] [`lxqt.obconf-qt` aarch64-linux](https://hydra.nixos.org/build/245626498/nixlog/3) @NixOS/lxqt 
- [ ] [`mailcore2` x86_64-linux](https://hydra.nixos.org/build/245486701/nixlog/4)
- [ ] [`mapserver` aarch64-darwin](https://hydra.nixos.org/build/245434861/nixlog/4) @NixOS/geospatial - fix https://github.com/NixOS/nixpkgs/pull/279418
- [ ] [`mysql-workbench` x86_64-linux](https://hydra.nixos.org/build/245755555/nixlog/3)
- [ ] [`openlierox` x86_64-linux](https://hydra.nixos.org/build/245474445/nixlog/4)
- [x] [`osinfo-db-tools` aarch64-darwin](https://hydra.nixos.org/build/245467415/nixlog/4)
- [ ] [`pdal` x86_64-darwin](https://hydra.nixos.org/build/245353431/nixlog/4) @NixOS/geospatial - fix https://github.com/NixOS/nixpkgs/pull/273948
- [x] [`php81Extensions.dom` x86_64-linux](https://hydra.nixos.org/build/245364434/nixlog/4) @NixOS/php
- [ ] [`php81Extensions.zend_test` x86_64-linux](https://hydra.nixos.org/build/245377983/nixlog/4)
- [ ] [`php83Packages.php-parallel-lint` x86_64-linux](https://hydra.nixos.org/build/245452993/nixlog/4)
- [ ] [`pidgin` aarch64-darwin](https://hydra.nixos.org/build/245347540/nixlog/6)
- [ ] [`precice` x86_64-linux](https://hydra.nixos.org/build/245587764/nixlog/4) @Scriptkiddi 
- [ ] [`pulseeffects-legacy` x86_64-linux](https://hydra.nixos.org/build/245763186/nixlog/2)
- [ ] [`rubyPackages_3_1.libxml-ruby` aarch64-linux](https://hydra.nixos.org/build/245458455/nixlog/4) cc @vrthra @manveru @marsam (not sure how to apply https://github.com/xml4r/libxml-ruby/pull/209)
- [x] [`rubyPackages_3_1.nokogiri` x86_64-darwin](https://hydra.nixos.org/build/245464310/nixlog/4)
- [ ] [`telepathy-gabble` aarch64-darwin](https://hydra.nixos.org/build/245478141/nixlog/4)
- [ ] [`virtualbox` x86_64-linux](https://hydra.nixos.org/build/245760105/nixlog/2) cc @svanderburg  not sure where the source is
- [ ] [`xmlcopyeditor` aarch64-darwin](https://hydra.nixos.org/build/245504931/nixlog/4) #273933
- [x] [`xmlsec` aarch64-darwin](https://hydra.nixos.org/build/245433949/nixlog/4)
- [ ] [`zeroadPackages.zeroad-unwrapped` aarch64-linux](https://hydra.nixos.org/build/245759050/nixlog/2) @chvp
