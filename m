From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klaus: patch for python 3.12
Date: Mon, 15 Jul 2024 11:17:32 +0000
Message-ID: <327203.rc1677666464@nixpkgs.nixlore.dev>
In-Reply-To: <327203.rc1677499007@nixpkgs.nixlore.dev>
References: <327203@nixpkgs.nixlore.dev> <327203.rc1677499007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327203#discussion_r1677666464
X-GitHub-Login: fin444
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

I moved them to after `prepatch` so it's chronological-ish
