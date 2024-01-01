From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] Electron updates
Date: Mon, 01 Jan 2024 11:36:48 +0000
Message-ID: <276896.c1873289072@nixpkgs.nixlore.dev>
In-Reply-To: <276896@nixpkgs.nixlore.dev>
References: <276896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276896#issuecomment-1873289072
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed exactly the derivation / store path you linked to is available on cache.nixos.org:

```
$ nix store ls -l --store https://cache.nixos.org /nix/store/7975n2mmwxb2an4xym4fizypiawr0rxf-electron-unwrapped-27.2.0
dr-xr-xr-x                    0 ./libexec

$ 
```
