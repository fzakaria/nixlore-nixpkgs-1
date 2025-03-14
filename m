From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Fri, 14 Mar 2025 17:51:31 +0000
Message-ID: <389071.rc1996023446@nixpkgs.nixlore.dev>
In-Reply-To: <389071.patch.84a86b6041c6@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.patch.84a86b6041c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r1996023446
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -206,6 +206,7 @@ in {
>    bittorrent = handleTest ./bittorrent.nix {};
>    blockbook-frontend = handleTest ./blockbook-frontend.nix {};
>    blocky = handleTest ./blocky.nix {};
> +  bookstack = handleTest ./bookstack.nix {};

handleTest was deprecated. You should use runTest https://github.com/NixOS/nixpkgs/issues/386873
