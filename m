From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockstream-electrs: init at 0.4.1-unstable-2024-11-25
Date: Tue, 10 Dec 2024 21:36:27 +0000
Message-ID: <318195.rc1878887718@nixpkgs.nixlore.dev>
In-Reply-To: <318195.patch.5ae74b88829e@nixpkgs.nixlore.dev>
References: <318195@nixpkgs.nixlore.dev> <318195.patch.5ae74b88829e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318195#discussion_r1878887718
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blockstream-electrs/package.nix b/pkgs/by-name/bl/blockstream-electrs/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    hash = "sha256-HAgdJZArFsoX28Ijn+VxjAUwLV9wUW/DLZYyjSiB4TQ=";
> +  };
> +
> +  patches = [
> +    # Support bitcoind v28's new default blocksxor flag
> +    # Upstream PR: <https://github.com/Blockstream/electrs/pull/130>
> +    ./bitcoind-v28.patch
> +  ];

The PR got merged, so you can drop the patch now and update to a later commit. After that I can merge :)
