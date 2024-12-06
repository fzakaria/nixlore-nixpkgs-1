From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pilipala: init at 1.0.24-unstable-2024-11-13
Date: Fri, 06 Dec 2024 15:56:29 +0000
Message-ID: <360273.rc1873554964@nixpkgs.nixlore.dev>
In-Reply-To: <360273.patch.b1198747dff0@nixpkgs.nixlore.dev>
References: <360273@nixpkgs.nixlore.dev> <360273.patch.b1198747dff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360273#discussion_r1873554964
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pilipala/package.nix b/pkgs/by-name/pi/pilipala/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +  pkg-config,
> +  makeDesktopItem,
> +  wrapGAppsHook3,
> +  copyDesktopItems,
> +}:
> +flutter319.buildFlutterApplication rec {
> +  pname = "pilipala";
> +  version = "1.0.24-unstable-2024-11-13";

Obviously when someone else is reading this, the question would arise: why not using a released version?
