From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblogging: add withSystemd option
Date: Mon, 23 Oct 2023 08:51:23 +0000
Message-ID: <262840.rc1368333207@nixpkgs.nixlore.dev>
In-Reply-To: <262840.rc1368088647@nixpkgs.nixlore.dev>
References: <262840@nixpkgs.nixlore.dev> <262840.rc1368088647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262840#discussion_r1368333207
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblogging/default.nix b/pkgs/development/libraries/liblogging/default.nix
> @@ -1,5 +1,6 @@
>  { lib, stdenv, fetchurl, pkg-config
> -, systemd ? null
> +, withSystemd ? true

Thanks!  This is one of those patches I'd been carrying since before `meta.availableOn` existed.
