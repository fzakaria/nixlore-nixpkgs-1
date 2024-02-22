From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: add withWaylandClipboard argument
Date: Thu, 22 Feb 2024 20:28:37 +0000
Message-ID: <287307.rc1499899261@nixpkgs.nixlore.dev>
In-Reply-To: <287307.patch.00d6265f186d@nixpkgs.nixlore.dev>
References: <287307@nixpkgs.nixlore.dev> <287307.patch.00d6265f186d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287307#discussion_r1499899261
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

Is this disabling any features or having any downside on x11 other than having this extra dependency? If not, I think we should just enabled it by default and not bother with an extra option here
