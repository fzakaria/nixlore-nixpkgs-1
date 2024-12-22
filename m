From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgsrip: init at 0.1.11
Date: Sun, 22 Dec 2024 21:07:44 +0000
Message-ID: <316209.rc1895057998@nixpkgs.nixlore.dev>
In-Reply-To: <316209.rc1895054016@nixpkgs.nixlore.dev>
References: <316209@nixpkgs.nixlore.dev> <316209.rc1895054016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316209#discussion_r1895057998
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgsrip/package.nix b/pkgs/by-name/pg/pgsrip/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "pgsrip";
> +  version = "0.1.11";
> +  pyproject = true;
> +
> +  disabled = python3Packages.pythonOlder "3.9";

Maybe not by default, but I don't think that it hurts to include this information in any case.
