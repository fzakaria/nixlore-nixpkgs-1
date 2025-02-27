From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Thu, 27 Feb 2025 13:12:50 +0000
Message-ID: <367552.rc1973557883@nixpkgs.nixlore.dev>
In-Reply-To: <367552.patch.6fe3a6135eb9@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev> <367552.patch.6fe3a6135eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#discussion_r1973557883
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
> @@ -22,19 +22,19 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://dec05eba.com/snapshot/gpu-screen-recorder.git.${finalAttrs.version}.tar.gz";
> -    hash = "sha256-w1dtFLSY71UileoF4b1QLKIHYWPE5c2KmsHyRPtn+sA=";
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";
> +    tag = version;
> +    hash = "sha256-EP3Rfa+Gb8ajoKn7zgU5MA14t0YBqVaKekDltSFHD6E=";

```suggestion
    hash = "sha256-GksUkyw8BOxLKrBD7q9rcs7IhvoujioFBJkma2vESdw=";
```
