From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Tue, 06 Aug 2024 23:00:35 +0000
Message-ID: <329721.rc1706196193@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1702850736@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1702850736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1706196193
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

Fixed.
