From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Fri, 09 Feb 2024 14:23:18 +0000
Message-ID: <287497.rc1484389779@nixpkgs.nixlore.dev>
In-Reply-To: <287497.r1872495616@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.r1872495616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1484389779
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/nis-one-click-backup/default.nix b/pkgs/applications/backup/nis-one-click-backup/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Simple Program to backup folders to an external location by copying them";
> +    homepage = "https://gitlab.com/dev-nis/nis-one-click-backup-qt";
> +    changelog = "https://gitlab.com/dev-nis/nis-one-click-backup-qt/-/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ];

[`meta.maintainers` must be set for new packages.](https://github.com/NixOS/nixpkgs/blob/2565ab7b53ae6966bd08e68203a89645961849b3/pkgs/README.md#meta-attributes)

Please read [`/maintainers/README.md`](https://github.com/NixOS/nixpkgs/blob/2565ab7b53ae6966bd08e68203a89645961849b3/maintainers/README.md), and then add your details to [`/maintainers/maintainers-list.nix`](https://github.com/NixOS/nixpkgs/blob/2565ab7b53ae6966bd08e68203a89645961849b3/maintainers/maintainer-list.nix). Commit that as a separate commit, preceding everything related to this package - look at the git history of the latter for the formatting of the commit title.

Then, adjust this line by adding yourself as the maintainer.
