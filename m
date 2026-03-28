From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Sat, 28 Mar 2026 23:13:02 +0000
Message-ID: <416165.rc3005446784@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2779771444@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2779771444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r3005446784
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -84,7 +84,7 @@ in
>        tor = 35;
>        cups = 36;
>        foldingathome = 37;
> -      sabnzbd = 38;
> +      #sabnzbd = 38; # dropped in 25.11

Resolved in #504535
