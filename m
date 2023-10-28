From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sat, 28 Oct 2023 05:08:41 +0000
Message-ID: <263242.rc1375169322@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1375166510@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1375166510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375169322
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris_server/default.nix b/pkgs/development/python-modules/mpris_server/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, unidecode
> +, setuptools
> +,
> +}:
> +buildPythonPackage rec {
> +  pname = "mpris_server";
> +  version = "0.4.2";
> +  format = "pyproject";

Okay I'll fix this tomorrow
