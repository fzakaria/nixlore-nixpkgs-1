From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Fri, 18 Jul 2025 11:40:45 +0000
Message-ID: <363992.rc2215838851@nixpkgs.nixlore.dev>
In-Reply-To: <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.patch.2e6e6a9e8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2215838851
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +      downloadPage = "https://zen-browser.app/download/";
> +      changelog = "https://zen-browser.app/release-notes/#${zenVersion}";
> +      license = lib.licenses.mpl20;
> +      maintainers = with lib.maintainers; [
> +        matthewpi
> +        titaniumtown
> +        eveeifyeve
> +      ];

According to https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package, every browser needs at least one committer among their maintainers:

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.

I checked and if I didn't make a mistake, this is currently not the case. This will eventually have to be resolved before merge.
