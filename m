From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mariadb: 1.1.4 -> 1.1.10
Date: Mon, 05 Aug 2024 13:25:56 +0000
Message-ID: <332473.rc1704120412@nixpkgs.nixlore.dev>
In-Reply-To: <332473.patch.07d389332467@nixpkgs.nixlore.dev>
References: <332473@nixpkgs.nixlore.dev> <332473.patch.07d389332467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332473#discussion_r1704120412
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -1,35 +1,43 @@
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "MariaDB Connector/Python";
>      homepage = "https://github.com/mariadb-corporation/mariadb-connector-python";
> -    license = licenses.lgpl21Only;
> -    maintainers = with maintainers; [ vanilla ];
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = with lib.maintainers; [ ];

@Pamplemousse?
