From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: restore
Date: Sun, 15 Sep 2024 17:53:55 +0000
Message-ID: <341302.rc1760199810@nixpkgs.nixlore.dev>
In-Reply-To: <341302.patch.c256b5c6b3ee@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev> <341302.patch.c256b5c6b3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302#discussion_r1760199810
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin/default.nix b/pkgs/applications/blockchains/dogecoin/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  zlib,
> +  miniupnpc,
> +  libevent,
> +  protobuf,
> +  qtbase ? null,
> +  wrapQtAppsHook ? null,
> +  qttools ? null,
> +  qmake ? null,

`qmake` is unused.
