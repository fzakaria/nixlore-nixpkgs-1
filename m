From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.zodb: refactor, add missing zope-testing
Date: Sat, 08 Feb 2025 16:01:09 +0000
Message-ID: <380059.rc1947856314@nixpkgs.nixlore.dev>
In-Reply-To: <380059.patch.bbc378d20ee3@nixpkgs.nixlore.dev>
References: <380059@nixpkgs.nixlore.dev> <380059.patch.bbc378d20ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380059#discussion_r1947856314
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zodb/default.nix b/pkgs/development/python-modules/zodb/default.nix
> @@ -18,6 +19,7 @@
>  buildPythonPackage rec {
>    pname = "zodb";
>    version = "6.0";
> +  pyproject = true;
>  
>    src = fetchPypi {
>      pname = "ZODB";

can you use fetchFromGitHub/GitLab/whever instead? I believe it is preferred now
