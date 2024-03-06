From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 3.11.0 -> 3.11.1
Date: Wed, 06 Mar 2024 02:08:29 +0000
Message-ID: <293531.rc1513722267@nixpkgs.nixlore.dev>
In-Reply-To: <293531.patch.8f7f11daef2b@nixpkgs.nixlore.dev>
References: <293531@nixpkgs.nixlore.dev> <293531.patch.8f7f11daef2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293531#discussion_r1513722267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/buildbot/master.nix b/pkgs/development/tools/continuous-integration/buildbot/master.nix
> @@ -70,14 +70,14 @@ let
>  
>    package = buildPythonApplication rec {
>      pname = "buildbot";
> -    version = "3.11.0";
> +    version = "3.11.1";
>      format = "pyproject";

For the next PR:
```suggestion
    pyproject = true;
```
The same should also be done for all plugins.
