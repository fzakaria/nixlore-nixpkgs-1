From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Wed, 12 Nov 2025 19:54:34 +0000
Message-ID: <420002.rc2519606762@nixpkgs.nixlore.dev>
In-Reply-To: <420002.patch.cdfe9595794d@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev> <420002.patch.cdfe9595794d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#discussion_r2519606762
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -116,4 +119,4 @@ stdenv.mkDerivation rec {
>      ];
>      mainProgram = "vintagestory";
>    };
> -}
> +})

I noticed that the `meta.platforms` is specified as `lib.platforms.linux`, but it packages the x86_64-linux binary.

Should it be specified as `[ "x86_64-linux" ]` instead?
