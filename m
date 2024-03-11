From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylablib: init at 1.4.2
Date: Mon, 11 Mar 2024 08:05:23 +0000
Message-ID: <294913.rc1519285782@nixpkgs.nixlore.dev>
In-Reply-To: <294913.patch.fb91078b8095@nixpkgs.nixlore.dev>
References: <294913@nixpkgs.nixlore.dev> <294913.patch.fb91078b8095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294913#discussion_r1519285782
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyft232/default.nix b/pkgs/development/python-modules/pyft232/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pyft232";
> +  version = "0.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "lsgunth";
> +    repo = "${pname}";

usage of pname is considered anti-pattern https://github.com/NixOS/nixpkgs/issues/277994
