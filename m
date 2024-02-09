From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Fri, 09 Feb 2024 14:11:52 +0000
Message-ID: <287497.rc1484373743@nixpkgs.nixlore.dev>
In-Reply-To: <287497.r1872495616@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.r1872495616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1484373743
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/nis-one-click-backup/default.nix b/pkgs/applications/backup/nis-one-click-backup/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, cmake
> +, ninja
> +, qt6
> +, wrapQtAppsHook
> +, extra-cmake-modules
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
