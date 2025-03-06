From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Thu, 06 Mar 2025 09:04:10 +0000
Message-ID: <384691.rc1982963319@nixpkgs.nixlore.dev>
In-Reply-To: <384691.r2663777669@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.r2663777669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r1982963319
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14375,19 +14375,16 @@ with pkgs;
> [...]
> -  mumble = (callPackages ../applications/networking/mumble {
> -      avahi = avahi-compat;
> -      jackSupport = config.mumble.jackSupport or false;
> -      speechdSupport = config.mumble.speechdSupport or false;
> -    }).mumble;
> -
> -  mumble_overlay = (callPackages ../applications/networking/mumble {}).overlay;
> +    })

Let's rather drop this patch from this PR and do this in a dedicated pull request.
