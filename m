From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustlings: init at 6.2.0
Date: Sat, 17 Aug 2024 23:06:20 +0000
Message-ID: <334610.rc1720847735@nixpkgs.nixlore.dev>
In-Reply-To: <334610.patch.bc9cbcde0ec2@nixpkgs.nixlore.dev>
References: <334610@nixpkgs.nixlore.dev> <334610.patch.bc9cbcde0ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334610#discussion_r1720847735
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustlings/package.nix b/pkgs/by-name/ru/rustlings/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pkg-config
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    cargo
> +    rustc
> +    clippy

Don't these need to be run on the buildPlatform and aren't these in buildRustPackage by default?
