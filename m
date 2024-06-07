From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycelium: 0.5.2 -> 0.5.3
Date: Fri, 07 Jun 2024 13:49:44 +0000
Message-ID: <317979.rc1631250354@nixpkgs.nixlore.dev>
In-Reply-To: <317979.patch.8eb7a98bbb7c@nixpkgs.nixlore.dev>
References: <317979@nixpkgs.nixlore.dev> <317979.patch.8eb7a98bbb7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317979#discussion_r1631250354
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mycelium/Cargo.lock b/pkgs/by-name/my/mycelium/Cargo.lock
> @@ -2233,7 +2501,7 @@ checksum = "e421abadd41a4225275504ea4d6566923418b7f05506fbc9c0fe86ba7396114b"
>  [[package]]
>  name = "tun"
>  version = "0.6.1"
> -source = "git+https://github.com/LeeSmet/rust-tun#eaad3340ef74475def7e080dedff77f7d830f3b8"

@MatthewCroughan see here.

The difference is a single commit: https://github.com/LeeSmet/rust-tun/commit/eb4d41c0a5d6a6e9c55340e2f61e50683d9f4731
