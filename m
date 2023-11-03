From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/archi: init smoke tests for Archi
Date: Fri, 03 Nov 2023 10:30:20 +0000
Message-ID: <264480.rc1381459067@nixpkgs.nixlore.dev>
In-Reply-To: <264480.patch.00d475e53c98@nixpkgs.nixlore.dev>
References: <264480@nixpkgs.nixlore.dev> <264480.patch.00d475e53c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264480#discussion_r1381459067
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
> @@ -7,6 +7,8 @@
>  , libsecret
>  , webkitgtk
>  , wrapGAppsHook
> +, archi

This isn't necessary and in fact will infrec if actually accessed.
