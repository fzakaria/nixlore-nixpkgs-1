From: "lucas-deangelis" <lucas-deangelis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mkdocs-autolinks-plugin: 0.7.1 -> 071
Date: Fri, 05 Apr 2024 09:14:19 +0000
Message-ID: <301686.rc1553236554@nixpkgs.nixlore.dev>
In-Reply-To: <301686.patch.d9a8add36d5c@nixpkgs.nixlore.dev>
References: <301686@nixpkgs.nixlore.dev> <301686.patch.d9a8add36d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301686#discussion_r1553236554
X-GitHub-Login: lucas-deangelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix b/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix
> @@ -8,15 +8,15 @@
>  
>  buildPythonPackage rec {
>    pname = "mkdocs-autolinks-plugin";
> -  version = "0.7.1";
> +  version = "071";

I'm not sure using using `071` as version number makes sense. The version tag is v_071, but the commit and the `setup.py` say:

> Bump version for release v0.7.1

See https://github.com/zachhannum/mkdocs-autolinks-plugin/commit/e2b649eb4db23459bcec121838f27c92c81f9ce1
