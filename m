From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.containers: 3.12 -> 3.13.1
Date: Thu, 14 Dec 2023 07:47:30 +0000
Message-ID: <273279.r1781223002@nixpkgs.nixlore.dev>
In-Reply-To: <273279@nixpkgs.nixlore.dev>
References: <273279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273279#pullrequestreview-1781223002
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have also built using the following commands to build the rev-deps I could find in `pkgs/development/ocaml-modules`:
```
nix build .#ocamlPackages.{containers-data,oseq,ppx_cstubs,tsort}
nix build .#ocaml-ng.ocamlPackages_5_1.{containers-data,cooltt,dscheck,oseq,ppx_cstubs,tsort}
```
From my point of view this looks good to go. Any other reservations @vbgl?

Reviewed-by: ulrikstrid <ulrikstrid@users.noreply.github.com>
