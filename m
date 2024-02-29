From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lan-mouse: init at 0.6.0
Date: Thu, 29 Feb 2024 13:49:53 +0000
Message-ID: <292333.rc1507614647@nixpkgs.nixlore.dev>
In-Reply-To: <292333.patch.10a27df4d64a@nixpkgs.nixlore.dev>
References: <292333@nixpkgs.nixlore.dev> <292333.patch.10a27df4d64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292333#discussion_r1507614647
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Mouse & keyboard sharing via LAN";
> +    homepage = "https://github.com/feschber/lan-mouse";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ pedrohlc ];
> +    platforms = lib.platforms.unix;

upstream claims windows support as well
