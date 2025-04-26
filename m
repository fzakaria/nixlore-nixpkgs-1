From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmatrix: refactor and adopt
Date: Sat, 26 Apr 2025 12:22:25 +0000
Message-ID: <385212.rc2061277873@nixpkgs.nixlore.dev>
In-Reply-To: <385212.patch.c8847c9f651f@nixpkgs.nixlore.dev>
References: <385212@nixpkgs.nixlore.dev> <385212.patch.c8847c9f651f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385212#discussion_r2061277873
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmatrix/package.nix b/pkgs/by-name/cm/cmatrix/package.nix
> @@ -4,32 +4,38 @@
> [...]
>    version = "2.0";
>  
>    src = fetchFromGitHub {
>      owner = "abishekvashok";
>      repo = "cmatrix";
> -    rev = "v${version}";
> +    tag = "v${finalAttrs.version}";
>      sha256 = "1h9jz4m4s5l8c3figaq46ja0km1gimrkfxm4dg7mf4s84icmasbm";

Sorry, I don't know how I missed this, but please change this to an sri hash


```suggestion
    hash = "sha256-...";
```
