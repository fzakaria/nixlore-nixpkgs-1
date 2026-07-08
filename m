From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Wed, 08 Jul 2026 10:44:44 +0000
Message-ID: <400417.rc3543272606@nixpkgs.nixlore.dev>
In-Reply-To: <400417.patch.36d605e6d357@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.patch.36d605e6d357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r3543272606
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sui/package.nix b/pkgs/by-name/su/sui/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +        else
> +          "macos-x86_64"; # src tarball triple
> +    in
> +
> +    # sui package built from binary
> +    # source builds blocked on rust / git issues
> +    # https://github.com/NixOS/nixpkgs/pull/282798
> +    # https://github.com/NixOS/nixpkgs/issues/303467

You can use fetchCargoVendor instead, where this issue was fixed: #387337
