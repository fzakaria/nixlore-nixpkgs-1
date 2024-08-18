From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sun, 18 Aug 2024 13:38:23 +0000
Message-ID: <334715.rc1720979078@nixpkgs.nixlore.dev>
In-Reply-To: <334715.rc1720961893@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.rc1720961893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720979078
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    langgraph-checkpoint
> +    psycopg
> +  ];
> +
> +  pythonImportsCheck = [ "langgraph.checkpoint.postgres" ];
> +
> +  # Tests require database connection
> +  doCheck = false;

Fixed.
