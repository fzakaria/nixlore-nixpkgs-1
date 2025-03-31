From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rdbtools: init at 0.1.15
Date: Mon, 31 Mar 2025 22:47:16 +0000
Message-ID: <393135.rc2021878830@nixpkgs.nixlore.dev>
In-Reply-To: <393135.rc2021836883@nixpkgs.nixlore.dev>
References: <393135@nixpkgs.nixlore.dev> <393135.rc2021836883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393135#discussion_r2021878830
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdbtools/default.nix b/pkgs/development/python-modules/rdbtools/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    redis
> +  ];
> +
> +  pythonImportsCheck = [ "rdbtools" ];
> +
> +  meta = {
> +    description = "Parse Redis dump.rdb files, Analyze Memory, and Export Data to JSON";
> +    homepage = "https://github.com/sripathikrishnan/redis-rdb-tools";

done
