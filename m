From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Colcon
Date: Sat, 05 Apr 2025 19:06:19 +0000
Message-ID: <396406.rc2029948032@nixpkgs.nixlore.dev>
In-Reply-To: <396406.rc2029945145@nixpkgs.nixlore.dev>
References: <396406@nixpkgs.nixlore.dev> <396406.rc2029945145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396406#discussion_r2029948032
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sha256 = "sha256-R/TVHPT305PwaVSisP0TtbgjCFBwCZkXOAgkYhCKpyY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [

ok
