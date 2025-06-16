From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clean: init at 3.1
Date: Mon, 16 Jun 2025 04:35:55 +0000
Message-ID: <393363.rc2149026679@nixpkgs.nixlore.dev>
In-Reply-To: <393363.patch.e9b6f129ae67@nixpkgs.nixlore.dev>
References: <393363@nixpkgs.nixlore.dev> <393363.patch.e9b6f129ae67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393363#discussion_r2149026679
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clean/package.nix b/pkgs/by-name/cl/clean/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      bmrips
> +      erin
> +    ];
> +    platforms = [
> +      "i686-linux"
> +      "x86_64-linux"
> +    ];

missing `mainProgram`
