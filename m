From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2-rs: init at 0.2.3
Date: Wed, 23 Oct 2024 21:22:53 +0000
Message-ID: <326294.rc1813634475@nixpkgs.nixlore.dev>
In-Reply-To: <326294.rc1813490082@nixpkgs.nixlore.dev>
References: <326294@nixpkgs.nixlore.dev> <326294.rc1813490082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326294#discussion_r1813634475
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpdris2-rs/package.nix b/pkgs/by-name/mp/mpdris2-rs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = version;
> +    hash = "sha256-0m1nRanzqzhu6dKDvHFX4srfBTLyh5ln6sVBWBGxxw0=";
> +  };
> +
> +  cargoHash = "sha256-WYk9vXhgAepitO3Smv/zxYt+V+aiB786cCfOcaGruQQ=";
> +
> +  postInstall = ''
> +    install -Dm644 misc/mpdris2-rs.service -t $out/share/systemd/user

Don't remember how I used this but I no longer use mpdris2-rs and recommend https://github.com/eonpatapon/mpDris2 instead. Thanks for reviewing!
