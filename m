From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Move all packages out of cinnamon scope
Date: Wed, 24 Jul 2024 14:10:11 +0000
Message-ID: <329199.rc1689895017@nixpkgs.nixlore.dev>
In-Reply-To: <329199.patch.0dbc48ae7025@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev> <329199.patch.0dbc48ae7025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199#discussion_r1689895017
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo-extensions/srcs.nix b/pkgs/desktops/cinnamon/nemo-extensions/srcs.nix
> @@ -1,15 +0,0 @@
> -{ fetchFromGitHub }:
> -
> -rec {
> -  # When you bump this, you should make sure all nemo-extensions
> -  # are actually using this file since we try to deal with tags
> -  # like nemo-fileroller-5.6.1 according to upstream's wishes.

What wishes are those?
