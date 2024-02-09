From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Fri, 09 Feb 2024 22:52:24 +0000
Message-ID: <287497.rc1484873468@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1484377683@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1484377683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1484873468
X-GitHub-Login: dev-nis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/nis-one-click-backup/default.nix b/pkgs/applications/backup/nis-one-click-backup/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cmake
> +    ninja
> +    wrapQtAppsHook
> +    extra-cmake-modules
> +  ];
> +
> +   buildInputs = [
> +    qt6.full

Is `qt6.qtbase` enough for a QML application? Or is that only for Qt Widgets?
