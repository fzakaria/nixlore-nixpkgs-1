From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.durus: fix build
Date: Wed, 05 Feb 2025 19:39:15 +0000
Message-ID: <376910.rc1943566122@nixpkgs.nixlore.dev>
In-Reply-To: <376910.patch.6044f86729be@nixpkgs.nixlore.dev>
References: <376910@nixpkgs.nixlore.dev> <376910.patch.6044f86729be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376910#discussion_r1943566122
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/durus/default.nix b/pkgs/development/python-modules/durus/default.nix
> @@ -14,6 +15,13 @@ buildPythonPackage rec {
>      hash = "sha256:1gzxg43zawwgqjrfixvcrilwpikb1ix9b7710rsl5ffk7q50yi3c";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/nascheme/durus/commit/501a802d3763a6091b97d2f7737e59bf133e88ba.patch";

This patch is [available](https://github.com/nascheme/durus/commit/ec9afa891aed851ed532da8624f69938e0988f43) in 4.3. Upstream just forgot to tag it.
