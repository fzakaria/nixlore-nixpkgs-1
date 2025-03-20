From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.smolagents: disable test that requires missing dep `mlx-lm`
Date: Thu, 20 Mar 2025 20:58:25 +0000
Message-ID: <391629.rc2006445321@nixpkgs.nixlore.dev>
In-Reply-To: <391629.patch.9bc0333ed569@nixpkgs.nixlore.dev>
References: <391629@nixpkgs.nixlore.dev> <391629.patch.9bc0333ed569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391629#discussion_r2006445321
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
> @@ -109,6 +109,7 @@ buildPythonPackage rec {
>      "test_e2b_executor_instantiation"
>      "test_flatten_messages_as_text_for_all_models"
>      "test_from_mcp"
> +    "test_get_mlx"

Seems only to fail on darwin.
