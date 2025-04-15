From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ckan: 1.35.2 -> 1.36.0; add updateScript
Date: Tue, 15 Apr 2025 10:18:58 +0000
Message-ID: <398819.rc2044191894@nixpkgs.nixlore.dev>
In-Reply-To: <398819.patch.642dba1ff9c9@nixpkgs.nixlore.dev>
References: <398819@nixpkgs.nixlore.dev> <398819.patch.642dba1ff9c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398819#discussion_r2044191894
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ck/ckan/package.nix b/pkgs/by-name/ck/ckan/package.nix
> @@ -9,15 +9,16 @@
> [...]
>    pname = "ckan";
> -  version = "1.35.2";
> +  version = "1.36.0";
>  
>    src = fetchurl {
>      url = "https://github.com/KSP-CKAN/CKAN/releases/download/v${version}/ckan.exe";
> -    sha256 = "sha256-SK2eKdH/bm+W+qU8XUHRD9uffmfp5bR4dBvBEUKCm8E=";
> +    sha256 = "sha256-Tw8s86FtBz/92uq2imFZm4n88NCCpePTpydoAoYsE3U=";

```suggestion
    hash = "sha256-Tw8s86FtBz/92uq2imFZm4n88NCCpePTpydoAoYsE3U=";
```
