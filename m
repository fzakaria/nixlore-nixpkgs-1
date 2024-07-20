From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.json2html: init at 1.3.0
Date: Sat, 20 Jul 2024 23:09:05 +0000
Message-ID: <328745.rc1685549051@nixpkgs.nixlore.dev>
In-Reply-To: <328745.rc1685541169@nixpkgs.nixlore.dev>
References: <328745@nixpkgs.nixlore.dev> <328745.rc1685541169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328745#discussion_r1685549051
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json2html/default.nix b/pkgs/development/python-modules/json2html/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "json2html";
> +  version = "1.1.1";

now using github 1.3.0
