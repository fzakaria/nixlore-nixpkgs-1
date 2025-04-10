From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Thu, 10 Apr 2025 14:01:08 +0000
Message-ID: <367552.rc2037500018@nixpkgs.nixlore.dev>
In-Reply-To: <367552.patch.6fe3a6135eb9@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev> <367552.patch.6fe3a6135eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#discussion_r2037500018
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
> -    hash = "sha256-7aUW0WhoTpkJhj9WjjI2lnq+vOCG53vl/4DckHmLPBo=";
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";
> +    tag = version;
> +    hash = "sha256-FO+T0x3WFLUWHWe0pUwahAdNkU1MWdGf8tF+h2vsh98=";

```suggestion
    hash = "sha256-SBW+B57bSKqQFuF7TK3PiRT+zODVlAnq0+sjv3/rsP0=";
```
