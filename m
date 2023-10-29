From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cherrypy-cors: init at 1.7.0
Date: Sun, 29 Oct 2023 17:08:40 +0000
Message-ID: <263671.rc1375475117@nixpkgs.nixlore.dev>
In-Reply-To: <263671.patch.9f3a78c8f218@nixpkgs.nixlore.dev>
References: <263671@nixpkgs.nixlore.dev> <263671.patch.9f3a78c8f218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263671#discussion_r1375475117
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cherrypy-cors/default.nix b/pkgs/development/python-modules/cherrypy-cors/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, httpagentparser
> +, cherrypy
> +}:
> +buildPythonPackage rec {
> +  pname = "cherrypy-cors";
> +  version = "1.7.0";
> +  format = "pyproject";
> +

```suggestion
  disabled = "3.8";

```
https://github.com/cherrypy/cherrypy-cors/blob/3b56853d1b57a45de8790205ace2f0dd33029e4f/setup.cfg#L18
