From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: add hd symlink for hexdump --canonical
Date: Sat, 20 Apr 2024 19:13:51 +0000
Message-ID: <298328.rc1573376169@nixpkgs.nixlore.dev>
In-Reply-To: <298328.patch.db5fa2493b51@nixpkgs.nixlore.dev>
References: <298328@nixpkgs.nixlore.dev> <298328.patch.db5fa2493b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298328#discussion_r1573376169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -109,6 +109,10 @@ stdenv.mkDerivation rec {
>      ln -svf "$swap/bin/"* $bin/bin/
>      '' + ''
>  
> +    ln -svf "$bin/bin/hexdump" "$bin/bin/hd"
> +    ln -svf "$man/share/man/man1/hexdump.1" "$man/share/man/man1/hd.1"
> +    '' + ''

```suggestion
```
