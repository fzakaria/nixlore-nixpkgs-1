From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.readme-renderer: rename from readme_renderer
Date: Mon, 22 Jan 2024 22:00:55 +0000
Message-ID: <279385.rc1462473434@nixpkgs.nixlore.dev>
In-Reply-To: <279385.patch.81eaeb461512@nixpkgs.nixlore.dev>
References: <279385@nixpkgs.nixlore.dev> <279385.patch.81eaeb461512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279385#discussion_r1462473434
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readme/default.nix b/pkgs/development/python-modules/readme/default.nix
> @@ -20,15 +20,15 @@ buildPythonPackage rec {
> [...]
>  
>    checkPhase = ''
>      pytest
>    '';
>  
>    # tests are not included with pypi release
> -  # package is not readme_renderer
> +  # package is not readme-renderer

Not your fault, but I don't understand the old (or new) version of this comment.
