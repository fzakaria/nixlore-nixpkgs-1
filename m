From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.embedding-reader: Fix build
Date: Tue, 25 Feb 2025 03:58:03 +0000
Message-ID: <384681.rc1968816730@nixpkgs.nixlore.dev>
In-Reply-To: <384681.rc1968269959@nixpkgs.nixlore.dev>
References: <384681@nixpkgs.nixlore.dev> <384681.rc1968269959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384681#discussion_r1968816730
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/embedding-reader/default.nix b/pkgs/development/python-modules/embedding-reader/default.nix
> @@ -23,7 +24,8 @@ buildPythonPackage rec {
>  
>    pythonRelaxDeps = [ "pyarrow" ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
> +    tqdm

oops, sorry about that and thanks for the feedback! I've pushed a change to put the list in alphabetical order.
