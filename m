From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stow: 2.3.1 -> 2.4.0
Date: Wed, 10 Apr 2024 10:16:47 +0000
Message-ID: <303021.rc1559195666@nixpkgs.nixlore.dev>
In-Reply-To: <303021.patch.2848915e9bc3@nixpkgs.nixlore.dev>
References: <303021@nixpkgs.nixlore.dev> <303021.patch.2848915e9bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303021#discussion_r1559195666
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/stow/default.nix b/pkgs/tools/misc/stow/default.nix
> @@ -1,15 +1,17 @@
> [...]
> -  name = "${pname}-${version}";
> +  version = "2.4.0";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/stow/stow-${version}.tar.bz2";
> -    sha256 = "0bs2b90wjkk1camcasy8kn403kazq6c7fj5m5msfl3navbgwz9i6";
> +    url = "mirror://gnu/stow/stow-${finalAttrs.version}.tar.bz2";
> +    sha256 = "sha256-p7rGc9qiRs9U/7SKET6t0gSmFWMOdrU7X2TYGidbd7M=";

```suggestion
    hash = "sha256-p7rGc9qiRs9U/7SKET6t0gSmFWMOdrU7X2TYGidbd7M=";
```
