From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Mon, 14 Apr 2025 21:46:50 +0000
Message-ID: <398562.rc2042990283@nixpkgs.nixlore.dev>
In-Reply-To: <398562@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2042990283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-auth/default.nix b/pkgs/development/python-modules/supabase-auth/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pydantic
> +    pyjwt
> +    pytest-mock
> +  ];
> +
> +  pythonImportsCheck = [ "supabase_auth" ];
> +
> +  # test aren't in pypi package

and same as the other
