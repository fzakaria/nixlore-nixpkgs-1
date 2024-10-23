From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruff missing python library
Date: Wed, 23 Oct 2024 06:30:53 +0000
Message-ID: <350608.c2431035185@nixpkgs.nixlore.dev>
In-Reply-To: <350608@nixpkgs.nixlore.dev>
References: <350608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350608#issuecomment-2431035185
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with a split of the binary:
```
/nix/store/4c5xs9gbsp8qz23a1zwbfyd05s4byyns-python3.12-ruff-0.7.0-bin
├───/nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36
│   ├───/nix/store/4hcdxyjf9yiq7qf3i4548drb6sjmwa1v-xgcc-13.3.0-libgcc
│   ├───/nix/store/jwsdpq2yxw43ixalh93z726czz7bay2j-libidn2-2.3.7
│   │   ├───/nix/store/w19cxz37j5nrkg8w80y91bga89310jgi-libunistring-1.2
│   │   │   └───/nix/store/w19cxz37j5nrkg8w80y91bga89310jgi-libunistring-1.2 [...]
│   │   └───/nix/store/jwsdpq2yxw43ixalh93z726czz7bay2j-libidn2-2.3.7 [...]
│   └───/nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36 [...]
├───/nix/store/y3kdn61k93rq2jx1lj2x72lnsk0l92qh-gcc-13.3.0-lib
│   ├───/nix/store/lw294qfdnf29lhxqwzy9byrmx975rvn9-gcc-13.3.0-libgcc
│   ├───/nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36 [...]
│   └───/nix/store/y3kdn61k93rq2jx1lj2x72lnsk0l92qh-gcc-13.3.0-lib [...]
└───/nix/store/sw3qrkzm853niy313h5zx7dp19kpn4nh-jemalloc-5.3.0
    ├───/nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36 [...]
    ├───/nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32
    │   ├───/nix/store/sl141d1g77wvhr050ah87lcyz2czdxa3-glibc-2.40-36 [...]
    │   └───/nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32 [...]
    ├───/nix/store/y3kdn61k93rq2jx1lj2x72lnsk0l92qh-gcc-13.3.0-lib [...]
    └───/nix/store/sw3qrkzm853niy313h5zx7dp19kpn4nh-jemalloc-5.3.0 [...]
```
