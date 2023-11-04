From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.canals: 0.8.1 -> 0.9.0
Date: Sat, 04 Nov 2023 01:48:50 +0000
Message-ID: <265342.rc1382313806@nixpkgs.nixlore.dev>
In-Reply-To: <265342.patch.2a074ffe328b@nixpkgs.nixlore.dev>
References: <265342@nixpkgs.nixlore.dev> <265342.patch.2a074ffe328b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265342#discussion_r1382313806
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/canals/default.nix b/pkgs/development/python-modules/canals/default.nix
> @@ -32,6 +33,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      networkx
> +    typing-extensions
>    ];
>  
>    passthru.optional-dependencies = {

There are changes in dependencies.
https://github.com/deepset-ai/canals/commit/2971b4de2aeea28704ad03931e16dd6f642ada8b
