From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: 0.75.2 -> 0.80.0
Date: Sun, 30 Mar 2025 17:21:39 +0000
Message-ID: <394651.rc2020204821@nixpkgs.nixlore.dev>
In-Reply-To: <394651.patch.4596c6380193@nixpkgs.nixlore.dev>
References: <394651@nixpkgs.nixlore.dev> <394651.patch.4596c6380193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394651#discussion_r2020204821
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
> @@ -4,30 +4,33 @@
> [...]
>    setuptools,
> -  tree-sitter-languages,
> +  tree-sitter-language-pack,
>  }:
>  
> -buildPythonPackage rec {
> +let
> +  version = "0.8.1";

Why are you extracting this value to a let block?
