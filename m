From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: 3.4.2 -> unstable-2025-06-04, add support for Qt
Date: Tue, 13 May 2025 01:50:16 +0000
Message-ID: <361809.rc2085781494@nixpkgs.nixlore.dev>
In-Reply-To: <361809.patch.5dc502e01095@nixpkgs.nixlore.dev>
References: <361809@nixpkgs.nixlore.dev> <361809.patch.5dc502e01095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361809#discussion_r2085781494
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gImageReader/package.nix b/pkgs/by-name/gi/gImageReader/package.nix
> @@ -28,21 +30,24 @@
>    gtkspell3,
>    gtkspellmm,
>    cairomm,
> +  withQt6 ? false ? false,
> +  kdePackages ? null,
> +  qt6Packages ? null,
> +  wrapQtAppsHook ? null,

this looks like it's always null , its not overridden in all-packages.nix
