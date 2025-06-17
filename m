From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 09:52:25 +0000
Message-ID: <388463.rc2151842410@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc1999435642@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc1999435642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151842410
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
> @@ -4,7 +4,7 @@
>    fetchFromGitHub,
>    autoreconfHook,
>    pkg-config,
> -  dovecot,
> +  dovecot_2_3, # this plugin is part of dovecot from 2.4 onwards

Is this resolved?
