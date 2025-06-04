From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: 2025.3 -> 2025.6
Date: Wed, 04 Jun 2025 13:56:57 +0000
Message-ID: <413876.rc2126674430@nixpkgs.nixlore.dev>
In-Reply-To: <413876@nixpkgs.nixlore.dev>
References: <413876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413876#discussion_r2126674430
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/default.nix b/pkgs/applications/networking/mullvad/default.nix
> @@ -5,5 +5,4 @@
>  lib.makeScope newScope (self: {
>    libwg = self.callPackage ./libwg.nix { };
>    mullvad = self.callPackage ./mullvad.nix { };
> -  openvpn-mullvad = self.callPackage ./openvpn.nix { };

IMO the OpenVPN removal is a bit premature -- I'd be comfortable removing it after the next NixOS release (25.11), but would rather not break users relying on it sooner than necessary.
