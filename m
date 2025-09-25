From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Thu, 25 Sep 2025 12:41:21 +0000
Message-ID: <363992.rc2378953668@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc2215838851@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc2215838851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2378953668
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

> Add one active committer from zen-browser to nixpkgs (probably best done in a pr to my branch)

No, you got this wrong. You don't need an active zen-browser committer.

You need someone who is a *committer in Nixpkgs*.
