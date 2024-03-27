From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nbdime: fix build for jupyter-server 2.13
Date: Wed, 27 Mar 2024 10:33:00 +0000
Message-ID: <298668.rc1540844243@nixpkgs.nixlore.dev>
In-Reply-To: <298668.rc1538611891@nixpkgs.nixlore.dev>
References: <298668@nixpkgs.nixlore.dev> <298668.rc1538611891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298668#discussion_r1540844243
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
> @@ -31,6 +31,11 @@ buildPythonPackage rec {
>      hash = "sha256-8adgwLAMG6m0lFwWzpJXfzk/tR0YTzUbdoW6boUCCY4=";
>    };
>  
> +  patches = [
> +    # see https://github.com/jupyter/nbdime/issues/749

I've added a comment now
