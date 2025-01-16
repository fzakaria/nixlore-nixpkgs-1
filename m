From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tivars: init at 0.9.2
Date: Thu, 16 Jan 2025 06:57:01 +0000
Message-ID: <371840.rc1917842481@nixpkgs.nixlore.dev>
In-Reply-To: <371840.rc1906104135@nixpkgs.nixlore.dev>
References: <371840@nixpkgs.nixlore.dev> <371840.rc1906104135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371840#discussion_r1917842481
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tivars/default.nix b/pkgs/development/python-modules/tivars/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tivars";
> +  version = "0.9.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Why have you marked this as resolved @ethancedwards8 ?
If using the GitHub sources is not possible, please add a comment in the file stating the reason.
