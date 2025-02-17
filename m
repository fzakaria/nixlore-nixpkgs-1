From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 2.3.0 -> 2.6.0
Date: Mon, 17 Feb 2025 08:22:59 +0000
Message-ID: <382604.rc1957797402@nixpkgs.nixlore.dev>
In-Reply-To: <382604.patch.1feaad04030d@nixpkgs.nixlore.dev>
References: <382604@nixpkgs.nixlore.dev> <382604.patch.1feaad04030d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382604#discussion_r1957797402
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -96,42 +109,32 @@ pythonpkgs.buildPythonApplication rec {
> [...]
> -    substituteInPlace mealie/services/backups_v2/alchemy_exporter.py \
> -      --replace-fail 'PROJECT_DIR = ' "PROJECT_DIR = Path('$out') #"
> -
> -    substituteInPlace mealie/db/init_db.py \
> -      --replace-fail 'PROJECT_DIR = ' "PROJECT_DIR = Path('$out') #"
> -
> -    substituteInPlace mealie/services/backups_v2/alchemy_exporter.py \
> -      --replace-fail '"script_location", path.join(PROJECT_DIR, "alembic")' '"script_location", "${src}/alembic"'

Why is this removed ?
Did something changed in upstream that makes it irrelevant ?
