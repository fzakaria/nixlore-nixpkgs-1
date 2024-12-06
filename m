From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202[301,401]: fix build on aarch64_darwin
Date: Fri, 06 Dec 2024 09:34:38 +0000
Message-ID: <362350.rc1872931595@nixpkgs.nixlore.dev>
In-Reply-To: <362350.patch.2a3534c45b92@nixpkgs.nixlore.dev>
References: <362350@nixpkgs.nixlore.dev> <362350.patch.2a3534c45b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362350#discussion_r1872931595
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/202401.nix b/pkgs/development/libraries/abseil-cpp/202401.nix
> @@ -38,5 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.asl20;
>      platforms = lib.platforms.all;
>      maintainers = [ lib.maintainers.GaetanLepage ];
> +    badPlatforms = [
> +      # clang++: error: unsupported option '-msse4.1' for target 'aarch64-apple-darwin'
> +    ];

```suggestion
```
