From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: build new yazi-cli tool
Date: Mon, 24 Jun 2024 02:40:21 +0000
Message-ID: <321937.rc1650271559@nixpkgs.nixlore.dev>
In-Reply-To: <321937.patch.f278ebb4e93b@nixpkgs.nixlore.dev>
References: <321937@nixpkgs.nixlore.dev> <321937.patch.f278ebb4e93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321937#discussion_r1650271559
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
> @@ -25,6 +25,8 @@ rustPlatform.buildRustPackage rec {
>  
>    env.YAZI_GEN_COMPLETIONS = true;
>  
> +  cargoBuildFlags = ["-p" "yazi-fm" "-p" "yazi-cli"];

I have added it to `default-members`, so we can remove this next version.

https://github.com/sxyazi/yazi/pull/944/files
