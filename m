From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxmaxima: 23.12.0 -> 24.02.0
Date: Sun, 04 Feb 2024 07:25:14 +0000
Message-ID: <286230.rc1477193698@nixpkgs.nixlore.dev>
In-Reply-To: <286230.patch.cb6c4d8ac0ea@nixpkgs.nixlore.dev>
References: <286230@nixpkgs.nixlore.dev> <286230.patch.cb6c4d8ac0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286230#discussion_r1477193698
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wxmaxima/default.nix b/pkgs/applications/science/math/wxmaxima/default.nix
> @@ -12,13 +12,13 @@
> [...]
> +  version = "24.02.0";
>  
>    src = fetchFromGitHub {
>      owner = "wxMaxima-developers";
>      repo = "wxmaxima";
>      rev = "Version-${finalAttrs.version}";
> -    sha256 = "sha256-5MOj4loZsD1Fhy+D7V6ZL4QFyVkWyIaxTcHe7R2xypo=";
> +    sha256 = "sha256-X4nx8zARToogQS4bfkv3CbsS2qU2uL9BBYw0Lw7QC18=";

```suggestion
    hash = "sha256-X4nx8zARToogQS4bfkv3CbsS2qU2uL9BBYw0Lw7QC18=";
```
