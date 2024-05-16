From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everdo: init at 1.9.0
Date: Thu, 16 May 2024 05:00:00 +0000
Message-ID: <311934.rc1602620571@nixpkgs.nixlore.dev>
In-Reply-To: <311934.patch.ff1eb41ffe2a@nixpkgs.nixlore.dev>
References: <311934@nixpkgs.nixlore.dev> <311934.patch.ff1eb41ffe2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311934#discussion_r1602620571
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/everdo/package.nix b/pkgs/by-name/ev/everdo/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +}:
> +appimageTools.wrapType2 rec {
> +  pname = "everdo";
> +  version = "1.9.0";
> +
> +  src = fetchurl {
> +    url = "https://release.everdo.net/${version}/Everdo-${version}.AppImage";
> +    sha256 = "sha256-0yxAzM+qmgm4E726QDYS9QwMdp6dUcuvjZzWYEZx7kU=";

```suggestion
    hash = "sha256-0yxAzM+qmgm4E726QDYS9QwMdp6dUcuvjZzWYEZx7kU=";
```
