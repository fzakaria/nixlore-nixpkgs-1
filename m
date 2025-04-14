From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Mon, 14 Apr 2025 21:46:40 +0000
Message-ID: <398562.rc2042990061@nixpkgs.nixlore.dev>
In-Reply-To: <398562.patch.c8e0b7876860@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.patch.c8e0b7876860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2042990061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/storage3/default.nix b/pkgs/development/python-modules/storage3/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    h2
> +  ];
> +
> +  build-system = [ poetry-core ];
> +
> +  pythonImportCheck = [ "storage3" ];
> +
> +  # tests aren't in pypi package

same
