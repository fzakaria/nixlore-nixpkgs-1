From: "JohnMolotov" <JohnMolotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Wed, 18 Dec 2024 01:37:51 +0000
Message-ID: <363124.rc1889473940@nixpkgs.nixlore.dev>
In-Reply-To: <363124.rc1889430425@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.rc1889430425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1889473940
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqsp/package.nix b/pkgs/by-name/qq/qqsp/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    adwaita-qt
> +    libadwaita
> +    adw-gtk3
> +    gnome-themes-extra
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-ugly
> +    qt5.qtmultimedia
> +    qt5.qtwebengine

The program built and ran fine without it, however I do see it listed as a dep so I've added it in case there's more subtle issues
