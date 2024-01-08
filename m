From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eduvpn-client: init at 4.2.0
Date: Mon, 08 Jan 2024 11:02:53 +0000
Message-ID: <278944.rc1444455426@nixpkgs.nixlore.dev>
In-Reply-To: <278944.rc1443781952@nixpkgs.nixlore.dev>
References: <278944@nixpkgs.nixlore.dev> <278944.rc1443781952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278944#discussion_r1444455426
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libeduvpn-common/default.nix b/pkgs/development/libraries/libeduvpn-common/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, buildGoModule
> +, fetchurl
> +, gcc
> +, pkg-config

oh, pkg-config was indeed obvious that it wasn't needed. gcc not so much, I guess go already includes that
