From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textual: 3.4.0 -> 3.5.0
Date: Mon, 23 Jun 2025 16:19:21 +0000
Message-ID: <418699.rc2162002737@nixpkgs.nixlore.dev>
In-Reply-To: <418699.rc2160305731@nixpkgs.nixlore.dev>
References: <418699@nixpkgs.nixlore.dev> <418699.rc2160305731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418699#discussion_r2162002737
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memray/package.nix b/pkgs/by-name/me/memray/package.nix
> @@ -58,6 +58,15 @@ python3Packages.buildPythonApplication rec {
>      # Import issue
>      "test_header_allocator"
>      "test_hybrid_stack_of_allocations_inside_ceval"
> +
> +    # Started failing since updating textual to 3.5.0:
> +    # AssertionError: assert False

Rephrased the comment.
