From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Mon, 14 Apr 2025 21:45:06 +0000
Message-ID: <398562.rc2042988600@nixpkgs.nixlore.dev>
In-Reply-To: <398562.patch.cd97d04c8b35@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.patch.cd97d04c8b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2042988600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gotrue/default.nix b/pkgs/development/python-modules/gotrue/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pydantic
> +    pyjwt
> +    pytest-mock
> +  ];
> +
> +  pythonImportsCheck = [ "gotrue" ];
> +
> +  # test aren't in pypi package

Then we fetch from git instead
