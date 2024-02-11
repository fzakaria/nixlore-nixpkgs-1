From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sun, 11 Feb 2024 22:26:34 +0000
Message-ID: <278454.rc1485677252@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.c1373dd3abaa@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.c1373dd3abaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1485677252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/mealie-logs-to-stdout.patch b/pkgs/by-name/me/mealie/mealie-logs-to-stdout.patch
> @@ -0,0 +1,103 @@
> [...]
> +index 29db504f..3da5ef84 100644
> +--- a/mealie/core/root_logger.py
> ++++ b/mealie/core/root_logger.py
> +@@ -9,7 +9,6 @@ DATA_DIR = determine_data_dir()
> + 
> + from .config import get_app_settings  # noqa E402
> + 
> +-LOGGER_FILE = DATA_DIR.joinpath("mealie.log")

Would it be enough to replace the file here with /dev/stdout or /dev/log?
