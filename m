From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Sun, 26 Nov 2023 10:15:48 +0000
Message-ID: <268559.rc1405369623@nixpkgs.nixlore.dev>
In-Reply-To: <268559.rc1405339649@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.rc1405339649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1405369623
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-rs/default.nix b/pkgs/os-specific/linux/tuxedo-rs/default.nix
> @@ -1,29 +1,38 @@
> [...]
>  , fetchFromGitHub
>  , rustPlatform
> +, testers
> +, tuxedo-rs
>  }:
>  let
>  
> +  pname = "tuxedo-rs";

I don't thinks that matters too much, does it?
I mean, if the repo location changes, we have to update the `src` anyway. I'd lean towards YAGNI on this.
