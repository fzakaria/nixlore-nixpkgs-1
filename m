From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.embedding-reader: Fix build
Date: Mon, 24 Feb 2025 19:16:16 +0000
Message-ID: <384681.rc1968269959@nixpkgs.nixlore.dev>
In-Reply-To: <384681.patch.8a019c473ff7@nixpkgs.nixlore.dev>
References: <384681@nixpkgs.nixlore.dev> <384681.patch.8a019c473ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384681#discussion_r1968269959
X-GitHub-Login: samuela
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

nit: please keep this list alphabetized
