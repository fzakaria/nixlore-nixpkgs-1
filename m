From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.whispers: 2.3.0 -> 2.4.0
Date: Sat, 02 Nov 2024 19:24:46 +0000
Message-ID: <353077.rc1826709448@nixpkgs.nixlore.dev>
In-Reply-To: <353077.patch.f5478d459063@nixpkgs.nixlore.dev>
References: <353077@nixpkgs.nixlore.dev> <353077.patch.f5478d459063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353077#discussion_r1826709448
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whispers/default.nix b/pkgs/development/python-modules/whispers/default.nix
> @@ -43,9 +53,14 @@ buildPythonPackage rec {
>      crossplane
>      jellyfish
>      jproperties
> +    jsonschema
> +    jsonschema-specifications

`astroid` can be removed from the dependency list (since version 2.3.0).
