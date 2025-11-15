From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-mysqlclient: init at 2.2.0.20250915
Date: Sat, 15 Nov 2025 10:46:01 +0000
Message-ID: <425400.rc2529784533@nixpkgs.nixlore.dev>
In-Reply-To: <425400.rc2402757481@nixpkgs.nixlore.dev>
References: <425400@nixpkgs.nixlore.dev> <425400.rc2402757481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425400#discussion_r2529784533
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-mysqlclient/default.nix b/pkgs/development/python-modules/types-mysqlclient/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +let
> +  version = "2.2.0.20250516";
> +in
> +buildPythonPackage {
> +  inherit version;
> +  pname = "types-mysqlclient";
> +  format = "setuptools";

Done
