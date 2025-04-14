From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarr: 2.4 -> 2.5, nixos/yarr: init
Date: Mon, 14 Apr 2025 09:49:57 +0000
Message-ID: <393922.rc2041806645@nixpkgs.nixlore.dev>
In-Reply-To: <393922.patch.ba3fecf0ef5f@nixpkgs.nixlore.dev>
References: <393922@nixpkgs.nixlore.dev> <393922.patch.ba3fecf0ef5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393922#discussion_r2041806645
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1437,6 +1437,7 @@ in
>    xterm = runTest ./xterm.nix;
>    xxh = runTest ./xxh.nix;
>    yabar = runTest ./yabar.nix;
> +  yarr = handleTest ./yarr.nix { };

It's better to use `runTest`, see https://github.com/NixOS/nixpkgs/issues/386873.
