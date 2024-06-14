From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-upnext: init at 1.1.9+matrix1
Date: Fri, 14 Jun 2024 07:59:07 +0000
Message-ID: <319239.rc1639429097@nixpkgs.nixlore.dev>
In-Reply-To: <319239.patch.7e6aaafc5870@nixpkgs.nixlore.dev>
References: <319239@nixpkgs.nixlore.dev> <319239.patch.7e6aaafc5870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319239#discussion_r1639429097
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/upnext/default.nix b/pkgs/applications/video/kodi/addons/upnext/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, rel, buildKodiAddon, fetchzip, addonUpdateScript }:
> +
> +buildKodiAddon rec {
> +  pname = "upnext";
> +  namespace = "service.upnext";
> +  version = "1.1.9+matrix.1";

When using the github repository below, `+matrix.1` prefix won't be needed.
