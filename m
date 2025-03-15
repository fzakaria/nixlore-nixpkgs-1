From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.atopile: init at 0.2.69
Date: Sat, 15 Mar 2025 15:18:48 +0000
Message-ID: <387962.rc1996968453@nixpkgs.nixlore.dev>
In-Reply-To: <387962.patch.bae59b9f7284@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev> <387962.patch.bae59b9f7284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962#discussion_r1996968453
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easyeda2ato/default.nix b/pkgs/development/python-modules/easyeda2ato/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "easyeda2ato";
> +  version = "0.2.7";
> +  pyproject = true;
> +
> +  # repo versions does not match
> +  src = fetchPypi {

Either "repo version does not not match" or "repo versions do not match".
