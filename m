From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Sat, 28 Mar 2026 23:13:15 +0000
Message-ID: <416165.rc3005446965@nixpkgs.nixlore.dev>
In-Reply-To: <416165.rc2779771665@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.rc2779771665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r3005446965
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -570,7 +570,7 @@ in
>        lambdabot = 191;
>        asterisk = 192;
>        plex = 193;
> -      sabnzbd = 194;
> +      #sabnzbd = 194; # dropped in 25.11

Resolved in #504535
