From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.augmax: unstable-2022-02-19 -> 0.3.1
Date: Wed, 18 Oct 2023 12:13:35 +0000
Message-ID: <261564.rc1363758731@nixpkgs.nixlore.dev>
In-Reply-To: <261564.rc1362633424@nixpkgs.nixlore.dev>
References: <261564@nixpkgs.nixlore.dev> <261564.rc1362633424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261564#discussion_r1363758731
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/augmax/default.nix b/pkgs/development/python-modules/augmax/default.nix
> @@ -3,22 +3,29 @@
>  , fetchFromGitHub
>  , jax
>  , jaxlib
> +, pythonOlder
> +, setuptools

Yes, of course I know that, but I accidentally forgot to sort by alphabetical order.
Thanks.
