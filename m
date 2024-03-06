From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipse: init at 0.0.6
Date: Wed, 06 Mar 2024 20:56:38 +0000
Message-ID: <293722.rc1515143865@nixpkgs.nixlore.dev>
In-Reply-To: <293722.patch.9e570d09eb38@nixpkgs.nixlore.dev>
References: <293722@nixpkgs.nixlore.dev> <293722.patch.9e570d09eb38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293722#discussion_r1515143865
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with lib; {
> +    description = "A useful clipboard manager TUI for Unix";
> +    homepage = "https://github.com/savedra1/clipse";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ savedra1 ];
> +    mainProgram = "clipse";
> +  };

Please sort meta attributes alphabetically.
