From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Sat, 13 Dec 2025 15:11:05 +0000
Message-ID: <420002.rc2616358385@nixpkgs.nixlore.dev>
In-Reply-To: <420002.rc2519606762@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev> <420002.rc2519606762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#discussion_r2616358385
X-GitHub-Login: dtomvan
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

Hm... I have no idea. I wonder if it could work on `aarch64-linux` too, since it's supported by the dotnet runtime that interprets the `.dll` files... but for now, since that would probably require patching out the vendored natives, I agree.
