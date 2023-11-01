From: "ludat" <ludat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotbot: init at 1.20.1
Date: Wed, 01 Nov 2023 18:28:21 +0000
Message-ID: <264729.rc1379160819@nixpkgs.nixlore.dev>
In-Reply-To: <264729.rc1378539749@nixpkgs.nixlore.dev>
References: <264729@nixpkgs.nixlore.dev> <264729.rc1378539749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264729#discussion_r1379160819
X-GitHub-Login: ludat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dotbot/default.nix b/pkgs/development/python-modules/dotbot/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, fetchPypi
> +, pytestCheckHook
> +, pyyaml
> +}:
> +
> +buildPythonPackage rec {

Yeah, I think this is not meant to be used as a library, I'll update it

Should it still be placed in the `/pkg/development/python-modules/` path? I see that chezmoi (which does something similar) lives on `/pkg/tools/misc/`
