From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uamqp: drop
Date: Thu, 12 Jun 2025 02:07:52 +0000
Message-ID: <415985.rc2141412255@nixpkgs.nixlore.dev>
In-Reply-To: <415985.patch.428b63d4ace5@nixpkgs.nixlore.dev>
References: <415985@nixpkgs.nixlore.dev> <415985.patch.428b63d4ace5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415985#discussion_r2141412255
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -792,6 +792,7 @@ mapAliases ({
>    types-enum34 = throw "types-enum34 is obselete since Python 3.4"; # added 2025-02-15
>    types-paramiko = throw "types-paramiko has been removed because it was unused."; # added 2022-05-30
>    types-typed-ast = throw "types-typed-ast was removed because so was typed-ast"; # added 2025-05-24
> +  uamqp = throw "'uamqp' has been removed because it is broken and unmaintained."; # added 2025-06-11

Unmaintained? It had a commit two days ago.
Maybe you should open an upstream issue about GCC 14.
