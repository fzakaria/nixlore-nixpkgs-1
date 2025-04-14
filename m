From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Mon, 14 Apr 2025 21:45:26 +0000
Message-ID: <398562.rc2042988889@nixpkgs.nixlore.dev>
In-Reply-To: <398562@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2042988889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/postgrest/default.nix b/pkgs/development/python-modules/postgrest/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    deprecation
> +    pydantic
> +    strenum
> +  ];
> +
> +  pythonImportsCheck = [ "postgrest" ];
> +
> +  # tests aren't in the pypi package

same as above
