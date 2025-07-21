From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.tree-sitter: 0.24.0-unstable-2025-06-02 -> 0.25.0
Date: Mon, 21 Jul 2025 12:55:32 +0000
Message-ID: <425432.rc2219137205@nixpkgs.nixlore.dev>
In-Reply-To: <425432.rc2218996219@nixpkgs.nixlore.dev>
References: <425432@nixpkgs.nixlore.dev> <425432.rc2218996219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425432#discussion_r2219137205
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
> @@ -15,16 +15,16 @@
> [...]
>    disabled = pythonOlder "3.10";
>  
>    src = fetchFromGitHub {
>      owner = "tree-sitter";
>      repo = "py-tree-sitter";
> -    rev = "9c78f3b8d10f81b97fbb2181c9333323d6375480";
> -    hash = "sha256-jPqTraGrYFXBlci4Zaleyp/NTQhvuI39tYWRckjnV2E=";
> +    rev = "v${version}";

Applied
