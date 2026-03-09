From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Mon, 09 Mar 2026 21:59:06 +0000
Message-ID: <363992.rc2908155098@nixpkgs.nixlore.dev>
In-Reply-To: <363992.rc2907408212@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev> <363992.rc2907408212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#discussion_r2908155098
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser/package.nix b/pkgs/by-name/ze/zen-browser/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    downloadPage = "https://zen-browser.app/download/";
> +    changelog = "https://zen-browser.app/release-notes/#${version}";
> +    maintainers = with lib.maintainers; [
> +      matthewpi
> +      titaniumtown
> +      eveeifyeve
> +    ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

> Is this a common-nitpick?

I'm not too sure, but it just looks cleaner that way, IMO.  The same would apply to `maintainers`.

For example, I wouldn't write `lib.maintainers.foo ++ lib.maintainers.bar`.  It not only looks ugly, but also isn't diff friendly.
