From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.extructures: 0.3.1 -> 0.4.0
Date: Mon, 23 Oct 2023 07:42:03 +0000
Message-ID: <262791.rc1368245569@nixpkgs.nixlore.dev>
In-Reply-To: <262791.patch.cde59b73640c@nixpkgs.nixlore.dev>
References: <262791@nixpkgs.nixlore.dev> <262791.patch.cde59b73640c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262791#discussion_r1368245569
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/extructures/default.nix b/pkgs/development/coq-modules/extructures/default.nix
> @@ -9,13 +9,15 @@
> [...]
>      { cases = [(range "8.11" "8.18") (isGe "1.12.0") ]; out = "0.3.1"; }
>      { cases = [(range "8.11" "8.14") (isLe "1.12.0") ]; out = "0.3.0"; }
>      { cases = [(range "8.10" "8.12") (isLe "1.12.0") ]; out = "0.2.2"; }
>    ] null;
>  
>    releaseRev = v: "v${v}";
>  
> +  release."0.4.0".sha256 = "sha256:1jbvawwmmczf9algdq81iqnrlmwwl8cxhwyrsi1kq3fmpvanx2f1";

```suggestion
  release."0.4.0".sha256 = "sha256-hItFO2XY2LTPSofPTKt3AfOEfiLliaYdzUXgDv4ea9Y=";
```
