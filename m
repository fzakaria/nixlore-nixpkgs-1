From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: add withWaylandClipboard argument
Date: Fri, 09 Feb 2024 06:21:41 +0000
Message-ID: <287307.rc1483907850@nixpkgs.nixlore.dev>
In-Reply-To: <287307.rc1483876811@nixpkgs.nixlore.dev>
References: <287307@nixpkgs.nixlore.dev> <287307.rc1483876811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287307#discussion_r1483907850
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
> +, withWaylandClipboard ? false

Hmm 🤔 I was thinking that flameshot itself hasn't made it default yet. But then again, only downside I see is the extra dependency on kguiaddons.

I guess more people will run into the problem of Wayland clipboard not working than people worrying about the extra dependency.

I'll set it to true by default 👍 Thanks for the suggestion!
