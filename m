From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/readeck + nixos/readeck: init
Date: Mon, 20 Jan 2025 21:07:18 +0000
Message-ID: <370354.rc1922845590@nixpkgs.nixlore.dev>
In-Reply-To: <370354.rc1912922985@nixpkgs.nixlore.dev>
References: <370354@nixpkgs.nixlore.dev> <370354.rc1912922985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370354#discussion_r1922845590
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -889,6 +889,7 @@ in {
>    rathole = handleTest ./rathole.nix {};
>    readarr = handleTest ./readarr.nix {};
>    realm = handleTest ./realm.nix {};
> +  readeck = handleTest ./readeck.nix {};

I am not sure what is the difference between `handleTest` and `runTest`, but when I change to `runTest` I get an infinite recursion.
