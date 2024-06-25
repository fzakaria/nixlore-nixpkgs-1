From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antimatter-dimensions: init at 0-unstable-2024-05-11
Date: Tue, 25 Jun 2024 02:43:43 +0000
Message-ID: <317242.rc1651909075@nixpkgs.nixlore.dev>
In-Reply-To: <317242.patch.3cf2c9a01847@nixpkgs.nixlore.dev>
References: <317242@nixpkgs.nixlore.dev> <317242.patch.3cf2c9a01847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317242#discussion_r1651909075
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +, writeScriptBin
> +, electronAppName ? "Antimatter Dimensions"
> +}:
> +
> +let
> + dummyElectronApp = ./app.js;
> +in
> +buildNpmPackage rec {

Maybe use `finalAttrs` instead of `rec`?
