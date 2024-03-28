From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Thu, 28 Mar 2024 15:34:34 +0000
Message-ID: <299777.rc1543182592@nixpkgs.nixlore.dev>
In-Reply-To: <299777.patch.559ba6bb59b4@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev> <299777.patch.559ba6bb59b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#discussion_r1543182592
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +          --set QT_PLUGIN_PATH "$IDADIR/plugins/platforms" \
> +          --set LD_LIBRARY_PATH "$IDADIR:${lib.makeLibraryPath libraries}"
> +
> +        ln -s $IDADIR/$bb $out/bin/$bb
> +      done
> +
> +      ls -la $IDADIR
> +

```suggestion

```
