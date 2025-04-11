From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-notification: init at 0.3.0
Date: Fri, 11 Apr 2025 22:15:39 +0000
Message-ID: <397636.rc2040357494@nixpkgs.nixlore.dev>
In-Reply-To: <397636.rc2040275443@nixpkgs.nixlore.dev>
References: <397636@nixpkgs.nixlore.dev> <397636.rc2040275443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397636#discussion_r2040357494
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-notification/default.nix b/pkgs/development/python-modules/colcon-notification/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pythonOlder,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "colcon-notification";
> +  version = "0.3.0";
> +  format = "setuptools";

That's no pyproject. It has no `pyproject.toml`
