From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: init at 0.24.3; nixos/stash: init
Date: Wed, 14 Feb 2024 04:00:53 +0000
Message-ID: <288428.rc1488856596@nixpkgs.nixlore.dev>
In-Reply-To: <288428.patch.28580476ee19@nixpkgs.nixlore.dev>
References: <288428@nixpkgs.nixlore.dev> <288428.patch.28580476ee19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288428#discussion_r1488856596
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
> @@ -0,0 +1,27 @@
> +import ./make-test-python.nix ({ lib, ... }:
> +
> +with lib;

similarly bad use of `with` imo
