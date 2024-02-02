From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 13:07:29 +0000
Message-ID: <278454.rc1476036913@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1473040200@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1473040200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1476036913
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  pname = "mealie";
> +  inherit version src;
> +  format = "pyproject";
> +
> +  patches = [
> +    ./mealie_statedir.patch
> +    ./mealie_init_db.patch
> +    ./mealie_logger.patch

In fact, please bring these upstream.
