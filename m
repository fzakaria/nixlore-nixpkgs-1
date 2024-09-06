From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jupyter-server-fileid: 0.9.2 -> 0.9.3
Date: Fri, 06 Sep 2024 19:25:05 +0000
Message-ID: <340155.rc1747617083@nixpkgs.nixlore.dev>
In-Reply-To: <340155.patch.24766d69d60b@nixpkgs.nixlore.dev>
References: <340155@nixpkgs.nixlore.dev> <340155.patch.24766d69d60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340155#discussion_r1747617083
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server-fileid/default.nix b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "jupyter-server-fileid";
> -  version = "0.9.2";
> +  version = "0.9.3";

```suggestion
  pyproject = true;

```
