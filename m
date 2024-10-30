From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ravedude: add darwin support
Date: Wed, 30 Oct 2024 09:47:09 +0000
Message-ID: <341988.rc1822239719@nixpkgs.nixlore.dev>
In-Reply-To: <341988.patch.ee8e2d9ac51c@nixpkgs.nixlore.dev>
References: <341988@nixpkgs.nixlore.dev> <341988.patch.ee8e2d9ac51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341988#discussion_r1822239719
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
> @@ -35,7 +39,7 @@ rustPlatform.buildRustPackage rec {
>      description = "Tool to easily flash code onto an AVR microcontroller with avrdude";
>      homepage = "https://crates.io/crates/ravedude";
>      license = with licenses; [ mit /* or */ asl20 ];
> -    platforms = platforms.linux;
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```
