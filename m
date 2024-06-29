From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Sat, 29 Jun 2024 01:35:54 +0000
Message-ID: <323256.rc1659468862@nixpkgs.nixlore.dev>
In-Reply-To: <323256.patch.778b4f84011e@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev> <323256.patch.778b4f84011e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#discussion_r1659468862
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -42,56 +44,69 @@ let
> [...]
> -    pkg-config
>      makeWrapper
> +    pkg-config
> +    rustPlatform.cargoSetupHook
> +    jq
> +    cargo
> +    rustc
> +    zstd

```suggestion
```
