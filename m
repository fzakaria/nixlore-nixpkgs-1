From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glock: migrate to buildGoModule
Date: Mon, 17 Jun 2024 18:43:02 +0000
Message-ID: <318572.rc1643291230@nixpkgs.nixlore.dev>
In-Reply-To: <318572.patch.5b76bf87f053@nixpkgs.nixlore.dev>
References: <318572@nixpkgs.nixlore.dev> <318572.patch.5b76bf87f053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318572#discussion_r1643291230
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glock/package.nix b/pkgs/by-name/gl/glock/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "robfig";
> +    repo = "glock";
> +    rev = "0ac7e52a4c8a9a7039a72b3c6a10e8be59bc6599";
> +    hash = "sha256-EDaLk83u1gRcvEjrfBrLZBQZ5unyD9LQA2TccOawXII=";
> +  };
> +
> +  vendorHash = "sha256-v3lfb+CXbTxzObDpubufD3Q1h6IhULcC/6spA6StfGw=";
> +  patches = [ ./modules.patch ];

Again, @luftmensch-luftmensch, should we open a PR with the changes upstream and fetch the patch here instead?
