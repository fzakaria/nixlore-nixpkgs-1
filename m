From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Thu, 26 Nov 2026 13:03:21 +0000
Message-ID: <405028.rc4708730710@nixpkgs.nixlore.dev>
In-Reply-To: <405028.r6074586182@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.r6074586182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r4708730710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-statemachine/default.nix b/pkgs/development/python-modules/python-statemachine/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-statemachine";
> +  version = "3.0.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

We prefer fetching from the primary source, aka here github
