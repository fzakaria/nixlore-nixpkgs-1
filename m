From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mathutils: init at 3.3.0
Date: Thu, 20 Jun 2024 17:05:09 +0000
Message-ID: <320946.rc1647884979@nixpkgs.nixlore.dev>
In-Reply-To: <320946.rc1646652132@nixpkgs.nixlore.dev>
References: <320946@nixpkgs.nixlore.dev> <320946.rc1646652132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320946#discussion_r1647884979
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mathutils/default.nix b/pkgs/development/python-modules/mathutils/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-uTca+BSfPz8F7hZctYOy33s/vJk1QG0cUFpSdrjlY68=";
> +  };
> +
> +  pythonImportsCheck = [ "mathutils" ];
> +
> +  meta = with lib; {
> +    description = "Utilities for working with datetime objects.";

This was completely wrong :-O I've put the correct description.
