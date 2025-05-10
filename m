From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: include extensions for GNOME 48
Date: Sat, 10 May 2025 09:44:32 +0000
Message-ID: <405612.rc2083089496@nixpkgs.nixlore.dev>
In-Reply-To: <405612.patch.e3e9b3303460@nixpkgs.nixlore.dev>
References: <405612@nixpkgs.nixlore.dev> <405612.patch.e3e9b3303460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405612#discussion_r2083089496
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -42,6 +41,7 @@
>    "true-color-window-invert@lynet101" = "true-color-window-invert";
>    "volume_scroller@francislavoie.github.io" = "volume-scroller-2";
>    "openweather-extension@penguin-teal.github.io" = "openweather-refined";
> +  "fuzzy-clock@keepawayfromfire.co.uk" = "fuzzy-clock-2";

This one does not need to be preserved. The renames are here for when previously colliding package resolves the collision by changing its `pname` on e.g.o.

In this case, the extension got dropped from `gnomeExtensions` since it only supports GNOME ≤ 45 so the rename does not do anything.
