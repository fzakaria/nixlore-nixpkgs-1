From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: add withWaylandClipboard argument
Date: Thu, 07 Mar 2024 21:33:48 +0000
Message-ID: <287307.rc1516862827@nixpkgs.nixlore.dev>
In-Reply-To: <287307.rc1499899261@nixpkgs.nixlore.dev>
References: <287307@nixpkgs.nixlore.dev> <287307.rc1499899261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287307#discussion_r1516862827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
> @@ -7,6 +7,8 @@
>  , qtsvg
>  , nix-update-script
>  , fetchpatch
> +, kguiaddons
> +, withWaylandClipboard ? true

If we don't know why we need the option, then we can just remove it for now and add it when we need it.
