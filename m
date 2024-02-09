From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Fri, 09 Feb 2024 22:59:04 +0000
Message-ID: <287497.rc1484876533@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1484395218@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1484395218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1484876533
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

Am I understanding this right? I move the package definition into another folder and delete everything I added from `all-packages.nix`? But where do I tell nix to use qt6Packages.callPackage then? This doesn't seem clear to me when reading the [documentation](https://github.com/NixOS/nixpkgs/blob/2565ab7b53ae6966bd08e68203a89645961849b3/pkgs/by-name/README.md) you gave me.
