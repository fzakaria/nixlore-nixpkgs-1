From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] templ: init at 0.2.476
Date: Sat, 30 Dec 2023 02:09:20 +0000
Message-ID: <275851.rc1438458114@nixpkgs.nixlore.dev>
In-Reply-To: <275851.patch.db43374d324c@nixpkgs.nixlore.dev>
References: <275851@nixpkgs.nixlore.dev> <275851.patch.db43374d324c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275851#discussion_r1438458114
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/templ/default.nix b/pkgs/development/tools/templ/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "database"
> +    "postgresql"
> +    "mssql"
> +    "sqlite3"
> +    "sqlboiler"
> +  ];
> +
> +  doCheck = false;

The tests seem to pass just fine, this should be removed.
