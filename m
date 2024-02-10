From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Sat, 10 Feb 2024 10:07:56 +0000
Message-ID: <287497.rc1485042520@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1484395218@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1484395218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1485042520
X-GitHub-Login: dev-nis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41948,4 +41948,6 @@ with pkgs;
>    insulator2 = callPackage ../applications/misc/insulator2 {};
>  
>    animdl = python3Packages.callPackage ../applications/video/animdl { };
> +
> +  one-click-backup = qt6Packages.callPackage ../applications/backup/nis-one-click-backup { };

I'm not really understanding what you mean here. So I need to just move my derivation to another directory and then it "just works" (no need to write the `qt6packages.callPackage `anywhere)? Because every time I've used `callPackage` without the `qt6packages`, the derivation didn't build (got an error with `wrapQtAppsHook`)
