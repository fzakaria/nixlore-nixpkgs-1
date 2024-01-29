From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2023-04-10 -> nightly-2024-02-09
Date: Mon, 29 Jan 2024 03:05:02 +0000
Message-ID: <282460.rc1469030816@nixpkgs.nixlore.dev>
In-Reply-To: <282460.patch.dfbb330b7b0e@nixpkgs.nixlore.dev>
References: <282460@nixpkgs.nixlore.dev> <282460.patch.dfbb330b7b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282460#discussion_r1469030816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ruffle/default.nix b/pkgs/applications/emulators/ruffle/default.nix
> @@ -73,29 +73,24 @@ rustPlatform.buildRustPackage rec {
> [...]
>        "nellymoser-rs-0.1.2" = "sha256-GykDQc1XwySOqfxW/OcSxkKCFJyVmwSLy/CEBcwcZJs=";
> -      "nihav_codec_support-0.1.0" = "sha256-rE9AIiQr+PnHC9xfDQULndSfFHSX4sqKkCAQYVNaJcQ=";
> +      "nihav_codec_support-0.1.0" = "sha256-HAJS4I6yyzQzCf+vmaFp1MWXpcUgFAHPxLhfMVXmN1c=";
>      };
>    };
>  
>    meta = with lib; {
>      description = "An Adobe Flash Player emulator written in the Rust programming language.";

```suggestion
    description = "An Adobe Flash Player emulator written in the Rust programming language";
```
See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes.
