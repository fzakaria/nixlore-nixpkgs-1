From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.emoji: 2.8.0 -> 2.9.0
Date: Fri, 02 Feb 2024 14:48:29 +0000
Message-ID: <273772.rc1476154782@nixpkgs.nixlore.dev>
In-Reply-To: <273772.rc1424207308@nixpkgs.nixlore.dev>
References: <273772@nixpkgs.nixlore.dev> <273772.rc1424207308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273772#discussion_r1476154782
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emoji/default.nix b/pkgs/development/python-modules/emoji/default.nix
> @@ -16,7 +16,7 @@ buildPythonPackage rec {
>      owner = "carpedm20";
>      repo = pname;
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-fnVY4KwiqvSVYijlDckLq6qDrBJj/rJGMwaQ1mMygek=";
> +    hash = "sha256-unPd0Z9hKN1mNsHleytYaKsnnMhpUn5K0ByH8vHc0AU=";
>    };

Since `updateScript` is set in python-modules, there is no need to add it explicitly unless it is complicated.
https://github.com/NixOS/nixpkgs/blob/48c81e4615ea4c451c414028434660f014d50b56/pkgs/development/interpreters/python/mk-python-derivation.nix#L308-L310
