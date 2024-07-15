From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klaus: patch for python 3.12
Date: Mon, 15 Jul 2024 08:50:12 +0000
Message-ID: <327203.rc1677499994@nixpkgs.nixlore.dev>
In-Reply-To: <327203.patch.9d739156560a@nixpkgs.nixlore.dev>
References: <327203@nixpkgs.nixlore.dev> <327203.patch.9d739156560a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327203#discussion_r1677499994
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/klaus/default.nix b/pkgs/development/python-modules/klaus/default.nix
> @@ -52,6 +53,15 @@ buildPythonPackage rec {
>    # Needs to set up some git repos
>    doCheck = false;
>  
> +  # TODO: remove when this is upstreamed
> +  patches = [
> +    (fetchpatch {
> +      name = "distutils.patch";
> +      url = "https://github.com/jonashaag/klaus/commit/d50d2aab97fd86c11f3b5a4c1ecbcf1e085f395f.patch";

can you can a link to PR in a comment above ?
