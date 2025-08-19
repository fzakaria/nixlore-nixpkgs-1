From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Tue, 19 Aug 2025 11:23:13 +0000
Message-ID: <415184.rc2284942847@nixpkgs.nixlore.dev>
In-Reply-To: <415184.rc2283875528@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.rc2283875528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2284942847
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  tkinter-gl,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "snappy";
> +  version = "3.2";
> +  pyproject = true;
> +

I think this can cause problems with nix-shell. Or does [this](https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2283877673) fix it?
