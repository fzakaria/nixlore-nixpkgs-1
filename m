From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.casa-formats-io: refactor
Date: Sun, 05 May 2024 08:45:51 +0000
Message-ID: <309039.rc1590250998@nixpkgs.nixlore.dev>
In-Reply-To: <309039.rc1590143113@nixpkgs.nixlore.dev>
References: <309039@nixpkgs.nixlore.dev> <309039.rc1590143113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309039#discussion_r1590250998
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
> @@ -32,18 +32,21 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace "cython==" "cython>="
> +      --replace "numpy>=2.0.0rc1" "numpy"

I removed the changes to `reproject` for now. I guess that it would be better to take it step by step.
