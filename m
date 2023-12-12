From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] irrd: 4.3.0.post1 -> 4.4.2
Date: Tue, 12 Dec 2023 13:33:10 +0000
Message-ID: <271179.rc1423999767@nixpkgs.nixlore.dev>
In-Reply-To: <271179.patch.163b88845df0@nixpkgs.nixlore.dev>
References: <271179@nixpkgs.nixlore.dev> <271179.patch.163b88845df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271179#discussion_r1423999767
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette-wtf/default.nix b/pkgs/development/python-modules/starlette-wtf/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, wtforms
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "starlette-wtf";
> +  version = "0.4.3";
> +  format = "setuptools";

Use pyproject format and pass setuptools via `nativeBuildInputs`
