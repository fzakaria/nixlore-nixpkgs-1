From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.discord-rpc: init at 5.1
Date: Mon, 09 Jun 2025 09:38:32 +0000
Message-ID: <415147.rc2135400943@nixpkgs.nixlore.dev>
In-Reply-To: <415147.rc2135046390@nixpkgs.nixlore.dev>
References: <415147@nixpkgs.nixlore.dev> <415147.rc2135046390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415147#discussion_r2135400943
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discord-rpc/default.nix b/pkgs/development/python-modules/discord-rpc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "discord-rpc";
> +  version = "5.1";
> +
> +  src = fetchPypi {

I'll see if they are willing to do so.
