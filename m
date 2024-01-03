From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Wed, 03 Jan 2024 01:18:21 +0000
Message-ID: <271597.rc1439993503@nixpkgs.nixlore.dev>
In-Reply-To: <271597.rc1415398661@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev> <271597.rc1415398661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#discussion_r1439993503
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -30,15 +30,15 @@ buildPythonPackage rec {
> [...]
>      certifi
>      charset-normalizer
>      idna
>      urllib3
>    ];
>  
> -  passthru.optional-dependencies = {
> +  optional-dependencies = {

This section should be updated.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-add-optional-dependencies-python-optional-dependencies
