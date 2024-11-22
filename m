From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 11:33:44 +0000
Message-ID: <357946.rc1853773973@nixpkgs.nixlore.dev>
In-Reply-To: <357946.patch.711a9c34957f@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.patch.711a9c34957f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853773973
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phase/update.sh b/pkgs/by-name/ph/phase/update.sh
> @@ -0,0 +1,42 @@
> [...]
> +done
> +echo "}"
> +} > "$SRIFILE"
> +
> +# Set the version in package.nix
> +sed -i \
> +'0,/version\s*=\s*".*";/s//version = "'"$VERSION"'";/' \
> +"$NIXCONFIG"

```suggestion
  '0,/version\s*=\s*".*";/s//version = "'"$VERSION"'";/' \
  "$NIXCONFIG"
```
