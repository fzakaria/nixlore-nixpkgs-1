From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chmlib: Also build binary utilities and developper libraries
Date: Tue, 04 Mar 2025 17:38:02 +0000
Message-ID: <386969.rc1979923382@nixpkgs.nixlore.dev>
In-Reply-To: <386969.patch.05841708916e@nixpkgs.nixlore.dev>
References: <386969@nixpkgs.nixlore.dev> <386969.patch.05841708916e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386969#discussion_r1979923382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chmlib/package.nix b/pkgs/by-name/ch/chmlib/package.nix
> @@ -21,6 +21,12 @@ stdenv.mkDerivation rec {
> [...]
>      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
>    };
> +  
> +  configureFlags = [
> +    "--enable-examples"
> +    "--enable-devel"
> +  ];
> +

```suggestion
```
Also pleas check the failing linters
