From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textual: 3.4.0 -> 3.5.0
Date: Sun, 22 Jun 2025 11:20:58 +0000
Message-ID: <418699.rc2160305731@nixpkgs.nixlore.dev>
In-Reply-To: <418699.patch.177f922fcc42@nixpkgs.nixlore.dev>
References: <418699@nixpkgs.nixlore.dev> <418699.patch.177f922fcc42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418699#discussion_r2160305731
X-GitHub-Login: gepbird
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

Probably not neccessary to open an upstream issue about it, they'll fix it when they bump textual
```suggestion
    # Snapshot tests are failing
```
