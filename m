From: "dev-nis" <dev-nis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Mon, 12 Feb 2024 08:18:52 +0000
Message-ID: <287497.rc1485848671@nixpkgs.nixlore.dev>
In-Reply-To: <287497.rc1484400402@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.rc1484400402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1485848671
X-GitHub-Login: dev-nis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/nis-one-click-backup/default.nix b/pkgs/applications/backup/nis-one-click-backup/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    hash = "sha256-JbgmfKEpKRj/ph8dkW0IRulmAhk6Dwv/1Z4j3hUgPXk=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    wrapQtAppsHook
> +    extra-cmake-modules

Even though you say it's not an requirement, I still implemented your suggestion with commit [6098f80](https://github.com/NixOS/nixpkgs/pull/287497/commits/6098f80dab4a5e5bddae62a9bd10e6ef6b8e2831)
