From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.29.0 -> 1.30.0
Date: Fri, 01 Dec 2023 19:25:38 +0000
Message-ID: <271482.rc1412493006@nixpkgs.nixlore.dev>
In-Reply-To: <271482.patch.f69a2325c77f@nixpkgs.nixlore.dev>
References: <271482@nixpkgs.nixlore.dev> <271482.patch.f69a2325c77f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271482#discussion_r1412493006
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pkcs11helper/default.nix b/pkgs/development/libraries/pkcs11helper/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.30.0";
>  
>    src = fetchFromGitHub {
>      owner = "OpenSC";
>      repo = "pkcs11-helper";
>      rev = "${pname}-${version}";
> -    sha256 = "sha256-HPaPmsCJ81NaS7mgRGbR7KFG6AM3s6HXdWKdfREhcLc=";
> +    sha256 = "sha256-FP3y/YHsPPqey4QfxIiC4QjruuK1K2Bg+2QL2gXDT+k=";

```suggestion
    hash = "sha256-FP3y/YHsPPqey4QfxIiC4QjruuK1K2Bg+2QL2gXDT+k=";
```
