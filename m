From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lwk: init at 0.3.0
Date: Sun, 01 Dec 2024 12:55:14 +0000
Message-ID: <292522.rc1864884157@nixpkgs.nixlore.dev>
In-Reply-To: <292522.patch.2b3750792b2e@nixpkgs.nixlore.dev>
References: <292522@nixpkgs.nixlore.dev> <292522.patch.2b3750792b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292522#discussion_r1864884157
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lw/lwk/package.nix b/pkgs/by-name/lw/lwk/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Blockstream";
> +    repo = "lwk";
> +    rev = "refs/tags/cli_${version}";
> +    hash = "sha256-TGtb7YjTd0MLpgB27djm9rTcEjUBX6slotBtLMyxG60=";
> +  };
> +
> +  cargoLock = { lockFile = ./Cargo.lock; };

There is a lockfile upstream, why copy it here?
