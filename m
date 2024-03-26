From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nbdime: fix build for jupyter-server 2.13
Date: Tue, 26 Mar 2024 05:23:58 +0000
Message-ID: <298668.rc1538611891@nixpkgs.nixlore.dev>
In-Reply-To: <298668.patch.9ecd9e01e590@nixpkgs.nixlore.dev>
References: <298668@nixpkgs.nixlore.dev> <298668.patch.9ecd9e01e590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298668#discussion_r1538611891
X-GitHub-Login: natsukium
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

I would like a comment on what this patch does, even without looking at the link.
