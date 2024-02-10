From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Sat, 10 Feb 2024 10:03:21 +0000
Message-ID: <287497.rc1485041095@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1484377683@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1484377683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1485041095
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

I will try that, thanks!
