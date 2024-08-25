From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 25 Aug 2024 13:07:34 +0000
Message-ID: <329721.rc1730335451@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712952629@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712952629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1730335451
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +            --prefix PATH : "$xar/bin" \
> +            --suffix PATH : "$libxslt/bin" \
> +            --add-flags -- \
> +            --add-flags "$src/xar/test/run-all.py"
> +        '';
> +  };
> +
> +  passthru.updateScript = gitUpdater { };

Marking this thread as resolved based on the comment above since nix-update release is non-blocking for the package implementation.
