From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apostrophe: 2.6.3 -> 3.0
Date: Sat, 04 May 2024 21:31:29 +0000
Message-ID: <309031.rc1590162365@nixpkgs.nixlore.dev>
In-Reply-To: <309031.patch.ca30363956b0@nixpkgs.nixlore.dev>
References: <309031@nixpkgs.nixlore.dev> <309031.patch.ca30363956b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309031#discussion_r1590162365
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apostrophe/package.nix b/pkgs/by-name/ap/apostrophe/package.nix
> @@ -1,59 +1,117 @@
> [...]
> +  fetchFromGitHub,
> +  python3Packages,
> +  meson,
> +  ninja,
> +  pkg-config,
> +  wrapGAppsHook4,
> +  desktop-file-utils,
> +  appstream-glib,

Packages are generally moving away from appstream-glib as it is unmaintained. Is it really needed?
