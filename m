From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] Recurse into python313Packages
Date: Fri, 15 Nov 2024 12:07:00 +0000
Message-ID: <354627.rc1843669519@nixpkgs.nixlore.dev>
In-Reply-To: <354627.rc1843241435@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev> <354627.rc1843241435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627#discussion_r1843669519
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -34,6 +34,7 @@ let
>            flask = super.flask.overridePythonAttrs (oldAttrs: rec {
>              version = "2.2.5";
>              format = "setuptools";
> +            pyproject = null;

No strong opinion. Was just focused on getting rid of the eval error.
