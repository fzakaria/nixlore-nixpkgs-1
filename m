From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: add hd symlink for hexdump --canonical
Date: Sun, 21 Apr 2024 10:33:13 +0000
Message-ID: <298328.rc1573704723@nixpkgs.nixlore.dev>
In-Reply-To: <298328.rc1573376169@nixpkgs.nixlore.dev>
References: <298328@nixpkgs.nixlore.dev> <298328.rc1573376169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298328#discussion_r1573704723
X-GitHub-Login: tmuehlbacher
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

Done, thanks for reviewing
