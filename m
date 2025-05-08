From: "coryschwartz" <coryschwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space2meta: init at 0.2.0
Date: Thu, 08 May 2025 18:12:13 +0000
Message-ID: <404752.rc2080215492@nixpkgs.nixlore.dev>
In-Reply-To: <404752.rc2076572427@nixpkgs.nixlore.dev>
References: <404752@nixpkgs.nixlore.dev> <404752.rc2076572427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404752#discussion_r2080215492
X-GitHub-Login: coryschwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2702,6 +2702,7 @@ with pkgs;
>      dual-function-keys =
>        callPackage ../tools/inputmethods/interception-tools/dual-function-keys.nix
>          { };
> +    space2meta = callPackage ../tools/inputmethods/interception-tools/space2meta.nix { };

I moved space2meta under pkgs/by-name.

This is a plugin for interception-tools, and the other plugins in tree don't use this convention. I can create a separate PR to move those plugins as well.
