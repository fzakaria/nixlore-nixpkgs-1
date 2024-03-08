From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: add withWaylandClipboard argument
Date: Fri, 08 Mar 2024 08:01:39 +0000
Message-ID: <287307.rc1517360158@nixpkgs.nixlore.dev>
In-Reply-To: <287307.rc1499899261@nixpkgs.nixlore.dev>
References: <287307@nixpkgs.nixlore.dev> <287307.rc1499899261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287307#discussion_r1517360158
X-GitHub-Login: bobvanderlinden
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

Ok, I've removed the option and made `USE_WAYLAND_CLIPBOARD` the default :+1:.
