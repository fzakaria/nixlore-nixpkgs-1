From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-notification-daemon: 1.28.0 -> 1.28.1
Date: Fri, 27 Sep 2024 20:38:28 +0000
Message-ID: <344897.rc1779130231@nixpkgs.nixlore.dev>
In-Reply-To: <344897.patch.fffa3af2bcd8@nixpkgs.nixlore.dev>
References: <344897@nixpkgs.nixlore.dev> <344897.patch.fffa3af2bcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344897#discussion_r1779130231
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-notification-daemon/default.nix b/pkgs/desktops/mate/mate-notification-daemon/default.nix
> @@ -18,11 +18,11 @@
> [...]
>    pname = "mate-notification-daemon";
> -  version = "1.28.0";
> +  version = "1.28.1";
>  
>    src = fetchurl {
>      url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "pDEDSOrYZsvLm0xGP00mXMapahp4KpQRoIsjvWXbsuA=";
> +    sha256 = "//71U76hW+z/XtQNZOGMI9O2ScRZnMHrHoL3BTOFOzQ=";

```suggestion
    hash = "sha256-//71U76hW+z/XtQNZOGMI9O2ScRZnMHrHoL3BTOFOzQ=";
```

Nitpick
