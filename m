From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.26 -> 0.27.0
Date: Sun, 02 Feb 2025 18:49:25 +0000
Message-ID: <378176.rc1938553784@nixpkgs.nixlore.dev>
In-Reply-To: <378176.rc1936959971@nixpkgs.nixlore.dev>
References: <378176@nixpkgs.nixlore.dev> <378176.rc1936959971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378176#discussion_r1938553784
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -35,33 +35,20 @@
> [...]
> -      url = "mirror://mozilla/firefox/releases/${version}esr/source/firefox-${version}esr.source.tar.xz";
> -      sha256 = "0lyg65v380j8i2lrylwz8a5ya80822l8vcnlx3dfqpd3s6zzjsay";
> -    };
> -    patches = (old.patches or [ ]) ++ [
> -      ./spidermonkey-cargo-toml.patch
> -    ];
> -  });
> -in

i think just pinning to the major version should be enought tho? (unless there are *actually* any issues)
