From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitra: Init at 3.9.0
Date: Sun, 01 Dec 2024 10:56:02 +0000
Message-ID: <356298.rc1864822901@nixpkgs.nixlore.dev>
In-Reply-To: <356298.rc1857331725@nixpkgs.nixlore.dev>
References: <356298@nixpkgs.nixlore.dev> <356298.rc1857331725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356298#discussion_r1864822901
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doCheck = false;
> +
> +  RUSTFLAGS = [
> +    # MEMO: mitra use ammonia crate with unstable rustc flag
> +    "--cfg=ammonia_unstable"
> +  ];
> +
> +  buildFeatures =

Probably no. Thank you for checking...!!
resolved: 8f6ebec4dd22acbdce6e70a2d15b74bacc31ee56
