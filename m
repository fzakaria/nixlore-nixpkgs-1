From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Thu, 26 Dec 2024 08:14:10 +0000
Message-ID: <323231.rc1897738061@nixpkgs.nixlore.dev>
In-Reply-To: <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1897738061
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -969,6 +969,7 @@ in {
>    stalwart-mail = handleTest ./stalwart-mail.nix {};
>    stargazer = runTest ./web-servers/stargazer.nix;
>    starship = handleTest ./starship.nix {};
> +  stash = handleTest ./stash.nix {};

should be limited to aarch64-linux and x86_64-linux only.

`handleTestOn ["aarch64-linux" "x86_64-linux"] ./stash.nix {};`
