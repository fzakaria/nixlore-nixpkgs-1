From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsncd: unstable-2024-03-18 -> unstable-2024-08-06
Date: Tue, 06 Aug 2024 22:04:39 +0000
Message-ID: <332688.rc1706160700@nixpkgs.nixlore.dev>
In-Reply-To: <332688.rc1706050180@nixpkgs.nixlore.dev>
References: <332688@nixpkgs.nixlore.dev> <332688.rc1706050180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332688#discussion_r1706160700
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nsncd/default.nix b/pkgs/os-specific/linux/nsncd/default.nix
> @@ -2,21 +2,29 @@
> [...]
> -, nix-gitignore
>  }:
>  
> -rustPlatform.buildRustPackage rec {
> +rustPlatform.buildRustPackage {
>    pname = "nsncd";
> -  version = "unstable-2024-03-18";
> +  version = "unstable-2024-08-06";

The commit introduced through the patch has been authored today.

See https://github.com/twosigma/nsncd/pull/119
