From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: fix build on rust 1.80
Date: Sat, 17 Aug 2024 08:31:38 +0000
Message-ID: <335073.rc1720740277@nixpkgs.nixlore.dev>
In-Reply-To: <335073.rc1719654214@nixpkgs.nixlore.dev>
References: <335073@nixpkgs.nixlore.dev> <335073.rc1719654214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335073#discussion_r1720740277
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -50,6 +50,9 @@ rustPlatform.buildRustPackage {
>    ];
>  
>    postPatch = ''
> +    # Use our Cargo.lock

I'm not sure how upstream not supporting stable Rust implies we'll need a different lockfile in other cases than this one?
