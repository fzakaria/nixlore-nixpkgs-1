From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.polyfactory: 2.18.1-unstable-2024-12-22 -> 2.19.0
Date: Tue, 18 Feb 2025 00:25:25 +0000
Message-ID: <380528.rc1958876340@nixpkgs.nixlore.dev>
In-Reply-To: <380528.rc1958304303@nixpkgs.nixlore.dev>
References: <380528@nixpkgs.nixlore.dev> <380528.rc1958304303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380528#discussion_r1958876340
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weaviate-client/default.nix b/pkgs/development/python-modules/weaviate-client/default.nix
> @@ -100,5 +100,9 @@ buildPythonPackage rec {
>      changelog = "https://github.com/weaviate/weaviate-python-client/releases/tag/${src.tag}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ happysalada ];
> +    badPlatforms = [
> +      # Wait for someone who want to fix it

https://gist.github.com/pbsds/7d2d4ee5d0e243e34d0e837839c6ac22
and with `__darwinAllowLocalNetworking = true;` added:
https://gist.github.com/pbsds/8bc43e7ad7cf918ebd593502fe7920ce
