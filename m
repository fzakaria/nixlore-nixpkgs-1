From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: add updateScript
Date: Thu, 04 Jul 2024 17:25:18 +0000
Message-ID: <324401.rc1665944332@nixpkgs.nixlore.dev>
In-Reply-To: <324401.patch.75ecdf96c1a3@nixpkgs.nixlore.dev>
References: <324401@nixpkgs.nixlore.dev> <324401.patch.75ecdf96c1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324401#discussion_r1665944332
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -25,7 +26,7 @@ rustPlatform.buildRustPackage rec {
>      owner = "YaLTeR";
>      repo = "niri";
>      rev = "v${version}";
> -    hash = "sha256-EdlOGL9RdO77HnZxv2UpPwrJdFH8qPrPSRtkBBV167s=";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";

```suggestion
    hash = "sha256-EdlOGL9RdO77HnZxv2UpPwrJdFH8qPrPSRtkBBV167s=";
```
