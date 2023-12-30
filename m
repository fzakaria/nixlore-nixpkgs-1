From: "luleyleo" <luleyleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] templ: init at 0.2.476
Date: Sat, 30 Dec 2023 09:59:17 +0000
Message-ID: <275851.rc1438538686@nixpkgs.nixlore.dev>
In-Reply-To: <275851.rc1438457431@nixpkgs.nixlore.dev>
References: <275851@nixpkgs.nixlore.dev> <275851.rc1438457431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275851#discussion_r1438538686
X-GitHub-Login: luleyleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/templ/default.nix b/pkgs/development/tools/templ/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "postgres"
> +    "orm"
> +    "database"
> +    "postgresql"
> +    "mssql"
> +    "sqlite3"
> +    "sqlboiler"
> +  ];

Ah, they were leftovers from the app I based this off from. I've removed them.
