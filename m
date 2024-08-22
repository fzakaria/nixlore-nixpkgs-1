From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nyxt bundled dependencies
Date: Thu, 22 Aug 2024 03:15:19 +0000
Message-ID: <321845.rc1726179983@nixpkgs.nixlore.dev>
In-Reply-To: <321845.patch.bab6f05d1949@nixpkgs.nixlore.dev>
References: <321845@nixpkgs.nixlore.dev> <321845.patch.bab6f05d1949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321845#discussion_r1726179983
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
> @@ -1,56 +1,104 @@
> [...]
> -, glib-networking, gsettings-desktop-schemas
> -, xclip, wl-clipboard, notify-osd, enchant
> +{ stdenv
> +, lib
> +, testers
> +, wrapGAppsHook3
> +, fetchzip
> +, sbcl_2_4_6

I think the convention for other packages is to just accept the bare program name, and pin it explicitly in all-packages.nix, though I may be mistaking
