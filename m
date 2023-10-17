From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.augmax: unstable-2022-02-19 -> 0.3.1
Date: Tue, 17 Oct 2023 19:08:28 +0000
Message-ID: <261564.rc1362633424@nixpkgs.nixlore.dev>
In-Reply-To: <261564.patch.d797abd1d552@nixpkgs.nixlore.dev>
References: <261564@nixpkgs.nixlore.dev> <261564.patch.d797abd1d552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261564#discussion_r1362633424
X-GitHub-Login: samuela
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

nit: i prefer to keep arguments a-z sorted in derivations i maintain
