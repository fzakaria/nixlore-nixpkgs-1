From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebuilderd: init at 0.22.1
Date: Sun, 03 Nov 2024 20:28:26 +0000
Message-ID: <343334.rc1827060420@nixpkgs.nixlore.dev>
In-Reply-To: <343334.patch.2c8bdd00fdf8@nixpkgs.nixlore.dev>
References: <343334@nixpkgs.nixlore.dev> <343334.patch.2c8bdd00fdf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343334#discussion_r1827060420
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rebuilderd/package.nix b/pkgs/by-name/re/rebuilderd/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +      bzip2
> +      openssl
> +      shared-mime-info
> +      sqlite
> +      xz
> +      zstd
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
