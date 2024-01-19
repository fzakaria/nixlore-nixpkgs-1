From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskreen: init at 2.0.4
Date: Fri, 19 Jan 2024 18:43:52 +0000
Message-ID: <282044.rc1459538780@nixpkgs.nixlore.dev>
In-Reply-To: <282044.patch.790bdc27c7b9@nixpkgs.nixlore.dev>
References: <282044@nixpkgs.nixlore.dev> <282044.patch.790bdc27c7b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282044#discussion_r1459538780
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskreen/package.nix b/pkgs/by-name/de/deskreen/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    meta = with lib; {
> +    license = licenses.agpl3;
> +    description = "Deskreen - Turn any device into a secondary screen for your computer";
> +    homepage = "https://deskreen.com";
> +    maintainers = with maintainers; [ leo248 ];
> +    platforms = platforms.unix;
> +    };

Please, fix indentation and sort attributes alphabetically.
