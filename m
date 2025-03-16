From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: 1.6.1 -> 1.7.0; enable TBB multi-threading support
Date: Sun, 16 Mar 2025 23:03:17 +0000
Message-ID: <390458.rc1997759825@nixpkgs.nixlore.dev>
In-Reply-To: <390458.patch.b49ff29cff6f@nixpkgs.nixlore.dev>
References: <390458@nixpkgs.nixlore.dev> <390458.patch.b49ff29cff6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390458#discussion_r1997759825
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
> @@ -22,7 +25,14 @@ stdenv.mkDerivation (finalAttrs: {
>      cmake
>    ];
>  
> +  buildInputs =
> +    [ ]
> +    ++ lib.optionals useTBB [

```suggestion
    lib.optionals useTBB [
```
