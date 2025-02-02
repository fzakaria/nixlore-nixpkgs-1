From: "rskew" <rskew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Sun, 02 Feb 2025 04:41:04 +0000
Message-ID: <378389.rc1938398987@nixpkgs.nixlore.dev>
In-Reply-To: <378389.rc1938275543@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.rc1938275543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r1938398987
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ duckdb ];
> +
> +  pythonImportsCheck = [ "logica" ];
> +
> +  meta = with lib; {

Done
