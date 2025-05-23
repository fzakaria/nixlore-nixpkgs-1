From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc: mention adding maintainers must be done in a separate commit
Date: Fri, 23 May 2025 20:06:16 +0000
Message-ID: <410292.rc2105347912@nixpkgs.nixlore.dev>
In-Reply-To: <410292.patch.99d123b129b6@nixpkgs.nixlore.dev>
References: <410292@nixpkgs.nixlore.dev> <410292.patch.99d123b129b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410292#discussion_r2105347912
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -111,7 +111,7 @@ Now that this is out of the way. To add a package to Nixpkgs:
>  
>     Some notes:
>  
> -   - Add yourself as the maintainer of the package.
> +   - Add yourself as the maintainer of the package, in a separate commit.

In the same commit actually. But adding yourself to `maintainer-list.nix` should happen in a separate commit.
