From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sat, 19 Jul 2025 03:11:04 +0000
Message-ID: <363992.rc2217119008@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc2215838851@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc2215838851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2217119008
X-GitHub-Login: eveeifyeve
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

This was already mentioned. Needs to wait for approval from maintainers already rejecting change.
