From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains-toolbox: 2.6.2.41321 -> 2.6.3.43718
Date: Wed, 18 Jun 2025 08:11:14 +0000
Message-ID: <417617.rc2153950301@nixpkgs.nixlore.dev>
In-Reply-To: <417617.patch.151b48c15993@nixpkgs.nixlore.dev>
References: <417617@nixpkgs.nixlore.dev> <417617.patch.151b48c15993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417617#discussion_r2153950301
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
> @@ -31,70 +32,168 @@ let
> [...]
> -      inherit updateScript;
> +in
> +selectKernel {
> +  linux =
> +    let
> +      src = sourceForVersion version;
> +    in
> +    buildFHSEnv {

Thanks for the tip!
