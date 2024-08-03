From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sat, 03 Aug 2024 17:28:09 +0000
Message-ID: <329721.rc1702850736@nixpkgs.nixlore.dev>
In-Reply-To: <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.patch.5eee6cf40ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1702850736
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +  outputs = [
> +    "out"
> +    "lib"
> +    "dev"
> +  ];
> +
> +  #separateDebugInfo = true;
> +  dontStrip = true;

Oops, forgot to change these lines after debugging.
