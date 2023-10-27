From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qbittorrent: 4.5.5 -> 4.6.0 + other changes
Date: Fri, 27 Oct 2023 09:00:16 +0000
Message-ID: <263111.rc1374281152@nixpkgs.nixlore.dev>
In-Reply-To: <263111.patch.42132a930e30@nixpkgs.nixlore.dev>
References: <263111@nixpkgs.nixlore.dev> <263111.patch.42132a930e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263111#discussion_r1374281152
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -1,58 +1,91 @@
> [...]
> +, wrapQtAppsHook
> +
> +, guiSupport ? true
> +, dbus ? null
> +, qtwayland
> +
> +, trackerSearch ? true
> +, python3 ? null

surely py3 is available everywhere?
