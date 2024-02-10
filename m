From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Sat, 10 Feb 2024 09:28:14 +0000
Message-ID: <287497.rc1485030786@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1484377683@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1484377683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1485030786
X-GitHub-Login: OPNA2608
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

For QML, try `qtdeclarative`.

![image](https://github.com/NixOS/nixpkgs/assets/23431373/da9a8b27-45f2-46dd-ba7c-d5795855e97d)
