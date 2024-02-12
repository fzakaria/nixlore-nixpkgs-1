From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Mon, 12 Feb 2024 08:36:46 +0000
Message-ID: <287497.rc1485863677@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1484377683@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1484377683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1485863677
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

Should now be fixed with commit [64ae0e7](https://github.com/NixOS/nixpkgs/pull/287497/commits/64ae0e7aaf0da36b871fd875485fb8177437ec20)
