From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 2.2.2 -> 2.2.3
Date: Wed, 17 Jul 2024 14:39:21 +0000
Message-ID: <327511.rc1681178086@nixpkgs.nixlore.dev>
In-Reply-To: <327511.patch.10c44b5ca109@nixpkgs.nixlore.dev>
References: <327511@nixpkgs.nixlore.dev> <327511.patch.10c44b5ca109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327511#discussion_r1681178086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
> @@ -1,53 +1,107 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-l1ILdO+xb0zx/TFM6Am9j5hq1RnIMNf2HU6YvslAj0w=";
> +    sha256 = "sha256-NJ2G6EkexYE4P3GD7PZ+lLEs1dqnoqIB2zfAOD5SQ8M=";
>    };
>  
> -  isLibrary = true;
> +  patches = [
> +    (fetchpatch {

```suggestion
    # Support cross platform vty 6.x with vty-crossplatform
    # https://github.com/crytic/echidna/pull/1290
    (fetchpatch {
```
