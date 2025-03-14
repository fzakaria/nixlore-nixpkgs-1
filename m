From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyroveil: init at 2.0.0
Date: Fri, 14 Mar 2025 22:16:53 +0000
Message-ID: <389645.rc1996364230@nixpkgs.nixlore.dev>
In-Reply-To: <389645.patch.68ce2d7cc687@nixpkgs.nixlore.dev>
References: <389645@nixpkgs.nixlore.dev> <389645.patch.68ce2d7cc687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389645#discussion_r1996364230
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/pyroveil/default.nix b/pkgs/tools/games/pyroveil/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      });
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    gcc
> +    git
> +    python311

Does it only build with Python 3.11? Usually we would use the default `python3` package
