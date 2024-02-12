From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Mon, 12 Feb 2024 13:51:35 +0000
Message-ID: <287497.rc1486208295@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1485930975@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1485930975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1486208295
X-GitHub-Login: dev-nis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/one-click-backup/package.nix b/pkgs/by-name/on/one-click-backup/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +, qt6
> +#, wrapQtAppsHook
> +, extra-cmake-modules
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "one-click-backup";
> +  version = "1.2.2.1";

Oh, I somehow forgot to publish a new release (I only added a new tag to git). Should be fixed now: [Version 1.2.2.1](https://gitlab.com/dev-nis/nis-one-click-backup-qt/-/releases/1.2.2.1)
