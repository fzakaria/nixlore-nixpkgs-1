From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] Recurse into python313Packages
Date: Fri, 15 Nov 2024 06:20:55 +0000
Message-ID: <354627.rc1843241435@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627#discussion_r1843241435
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -34,6 +34,7 @@ let
>            flask = super.flask.overridePythonAttrs (oldAttrs: rec {
>              version = "2.2.5";
>              format = "setuptools";
> +            pyproject = null;

Why not override `build-system` instead?
