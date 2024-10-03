From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:09:50 +0000
Message-ID: <346043.rc1786847810@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786132562@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786132562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786847810
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix b/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix
> @@ -0,0 +1,51 @@
> [...]
> +      hash = "sha256-PzvLq94eNhP0+rLwGMKcMzxuD6MlrNI7iT/eV0obtSE=";
> +    };
> +
> +    patches = [
> +      # Add missing symbol definitions needed to build `zlog` in system_cmds.
> +      # https://github.com/matthewbauer/CoreSymbolication/pull/2
> +      ../patches/0001-Add-function-definitions-needed-to-build-zlog-in-sys.patch
> +      ../patches/0002-Add-CF_EXPORT-To-const-symbols.patch

I don’t want anything targeting my GitHub.
