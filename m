From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursors: init at 2021-09-18
Date: Thu, 07 Dec 2023 19:28:21 +0000
Message-ID: <266094.rc1419509673@nixpkgs.nixlore.dev>
In-Reply-To: <266094.rc1418115438@nixpkgs.nixlore.dev>
References: <266094@nixpkgs.nixlore.dev> <266094.rc1418115438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266094#discussion_r1419509673
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimix-cursors/package.nix b/pkgs/by-name/vi/vimix-cursors/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    repo = "vimix-cursors";
> +    rev = "9bc292f40904e0a33780eda5c5d92eb9a1154e9c";
> +    hash = "sha256-zW7nJjmB3e+tjEwgiCrdEe5yzJuGBNdefDdyWvgYIUU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    inkscape
> +    py

Good point.
