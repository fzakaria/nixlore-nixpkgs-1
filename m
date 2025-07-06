From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [staging-next] Pile of assorted fixes found while rebuilding my flake
Date: Sun, 06 Jul 2025 10:37:14 +0000
Message-ID: <422890.rc2188157844@nixpkgs.nixlore.dev>
In-Reply-To: <422890.rc2188156395@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev> <422890.rc2188156395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890#discussion_r2188157844
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-ld/package.nix b/pkgs/by-name/ni/nix-ld/package.nix
> @@ -17,6 +17,8 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-ULoitJD5bMu0pFvh35cY5EEYywxj4e2fYOpqZwKB1lk=";
>    };
>  
> +  patches = [ ./rust-1.88.patch ];

https://github.com/nix-community/nix-ld/pull/169, will add a comment.
