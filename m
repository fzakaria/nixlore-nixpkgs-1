From: "Dawoox" <Dawoox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neocities-cli: init at 0.0.18
Date: Thu, 22 Feb 2024 20:34:00 +0000
Message-ID: <290514.rc1499903874@nixpkgs.nixlore.dev>
In-Reply-To: <290514.rc1499800071@nixpkgs.nixlore.dev>
References: <290514@nixpkgs.nixlore.dev> <290514.rc1499800071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290514#discussion_r1499903874
X-GitHub-Login: Dawoox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neocities-cli/package.nix b/pkgs/by-name/ne/neocities-cli/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +, lib
> +, bundlerApp
> +, bundlerUpdateScript
> +, installShellFiles
> +}:
> +
> +let
> +  ttBundlerApp = bundlerApp rec {

Yes, I just realize I can cut in half the size of the file quite easily.
