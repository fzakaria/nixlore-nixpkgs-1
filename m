From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Sun, 26 Nov 2023 07:08:48 +0000
Message-ID: <268559.rc1405339649@nixpkgs.nixlore.dev>
In-Reply-To: <268559.patch.25041c54e20a@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.patch.25041c54e20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1405339649
X-GitHub-Login: xaverdh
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

Not sure if deduping `pname` is a good idea, since the repository location might one day change without the package name changing..
Deduping `version` is a good idea, I think.
