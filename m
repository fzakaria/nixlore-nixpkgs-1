From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin, jellyfin-web: 10.9.1 -> 10.9.3, 10.9.2 -> 10.9.3
Date: Mon, 27 May 2024 07:38:37 +0000
Message-ID: <314775.rc1615608526@nixpkgs.nixlore.dev>
In-Reply-To: <314775.rc1615514386@nixpkgs.nixlore.dev>
References: <314775@nixpkgs.nixlore.dev> <314775.rc1615514386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314775#discussion_r1615608526
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
> @@ -1,41 +1,44 @@
> [...]
> -  fetchFromGitHub,
> -  buildNpmPackage,
> -  nix-update-script,
> -  pkg-config,
> -  xcbuild,
> -  pango,
> -  giflib,
> -  darwin,

> Did you use `nixfmt`? There is no consensus in Nixpkgs about it's formatting rules, and this change enlarges the diff for no good reason.

The outdated code that you're commenting on was formatted by whatever `nixd` uses. Now, I  used `nixfmt-rfc-style` on both files and rebased. The usage of `nixfmt-rfc-style` appears to be encouraged, so I'll keep it like how it is now.
