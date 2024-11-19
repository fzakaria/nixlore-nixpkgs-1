From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: use new cargo fetcher part 9
Date: Tue, 19 Nov 2024 14:38:36 +0000
Message-ID: <357275.rc1848486066@nixpkgs.nixlore.dev>
In-Reply-To: <357275.patch.086a7e721fea@nixpkgs.nixlore.dev>
References: <357275@nixpkgs.nixlore.dev> <357275.patch.086a7e721fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357275#discussion_r1848486066
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
> @@ -21,15 +21,8 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    # must use our own Cargo.lock due to git dependencies

Nit: outdated comment.
