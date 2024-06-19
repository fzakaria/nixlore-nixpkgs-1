From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.44.1 -> 1.46.0 (fix build and outdated electron)
Date: Wed, 19 Jun 2024 06:53:49 +0000
Message-ID: <320554.rc1645508877@nixpkgs.nixlore.dev>
In-Reply-To: <320554.rc1644666544@nixpkgs.nixlore.dev>
References: <320554@nixpkgs.nixlore.dev> <320554.rc1644666544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320554#discussion_r1645508877
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
> @@ -1,7 +1,7 @@
>  { lib
>  , buildNpmPackage
>  , copyDesktopItems
> -, electron_28
> +, electron_30

Done. Also I find it less readable and I don't expect many people wanting to patch their electron in comparison.
