From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppp systemd integration
Date: Tue, 12 Dec 2023 19:19:25 +0000
Message-ID: <273756.c1852662049@nixpkgs.nixlore.dev>
In-Reply-To: <273756@nixpkgs.nixlore.dev>
References: <273756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273756#issuecomment-1852662049
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix why-depends --derivation -f '<nixpkgs>' gimp ppp
> /nix/store/56q1icjbhp1hw3pfw84ql28amh5pz8dw-gimp-2.10.36.drv
> └───/nix/store/7mrc8nqy2g3l1x5wan00bngrz76c52s2-glib-networking-2.76.1.drv
>     └───/nix/store/n1cmpcjqfbb2bx6ryk1dhnkrfy47y321-libproxy-0.4.18.drv
>         └───/nix/store/h9vb1n184ws0rvyccyhb7q86mhi0q5gz-networkmanager-1.44.2.drv
>             └───/nix/store/8p1lcy555m1vk0x0n8xvky7s01d57k2v-ppp-2.5.0.drv
> ```
Ah. `glib` would it explain it – thanks!
