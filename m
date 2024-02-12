From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Mon, 12 Feb 2024 14:48:47 +0000
Message-ID: <287497.rc1486289523@nixpkgs.nixlore.dev>
In-Reply-To: <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1486289523
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/one-click-backup/package.nix b/pkgs/by-name/on/one-click-backup/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Simple Program to backup folders to an external location by copying them";
> +    homepage = "https://gitlab.com/dev-nis/nis-one-click-backup-qt";
> +    changelog = "https://gitlab.com/dev-nis/nis-one-click-backup-qt/-/blob/${finalAttrs.version}/CHANGELOG.md";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ NIS ];
> +    mainProgram = "one-click-backup";

The installed executable is called `NIS_One-Click-Backup_Qt`.

```suggestion
    mainProgram = "NIS_One-Click-Backup_Qt";
```
