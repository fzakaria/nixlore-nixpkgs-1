From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Fri, 09 Feb 2024 22:51:57 +0000
Message-ID: <287497.rc1484873276@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1484377683@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1484377683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1484873276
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

Well that's a problem I was already thinking about. The problem is, I'm not sure what parts my application needs. It is a QML application, but I didn't find a '`qt6.qml`' or 'qt6.quick' or something like that on _search.nixos.org_ (only `qt6.qtquick3d`, but that's not right, is it?), so I'm unsure what I should write here.
