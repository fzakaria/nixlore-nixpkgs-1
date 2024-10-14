From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marimo: 0.9.1 -> 0.9.9
Date: Mon, 14 Oct 2024 20:50:33 +0000
Message-ID: <348012.rc1800123096@nixpkgs.nixlore.dev>
In-Reply-To: <348012.rc1800087235@nixpkgs.nixlore.dev>
References: <348012@nixpkgs.nixlore.dev> <348012.rc1800087235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348012#discussion_r1800123096
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "narwhals";
> +  version = "1.9.2";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;

Thanks!
