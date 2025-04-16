From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Wed, 16 Apr 2025 14:32:19 +0000
Message-ID: <398562.rc2047075291@nixpkgs.nixlore.dev>
In-Reply-To: <398562.rc2042990458@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.rc2042990458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2047075291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supafunc/default.nix b/pkgs/development/python-modules/supafunc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    h2
> +  ];
> +
> +  build-system = [ poetry-core ];
> +
> +  pythonImportsCheck = [ "supafunc" ];
> +
> +  # tests are not in pypi package

Did you add pytestCheckHook to nativeBuildInputs?
