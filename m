From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Wed, 31 Jul 2024 09:50:05 +0000
Message-ID: <331157.rc1698234169@nixpkgs.nixlore.dev>
In-Reply-To: <331157.rc1698216008@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev> <331157.rc1698216008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1698234169
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywebcopy/default.nix b/pkgs/development/python-modules/pywebcopy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "Python package for cloning complete webpages and websites to local storage";
> +    homepage = "https://github.com/rajatomar788/pywebcopy/";
> +    license = lib.licenses.asl20;
> +    mainProgram = "pywebcopy";
> +    maintainers = with lib.maintainers; [ d3vil0p3r ];
> +    platforms = lib.platforms.unix;

Removed `platforms`.
