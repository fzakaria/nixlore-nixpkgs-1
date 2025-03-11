From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0-unstable-2025-02-20 -> sioyek3-alpha0-unstable-2025-03-05
Date: Tue, 11 Mar 2025 01:25:43 +0000
Message-ID: <387360.rc1988223465@nixpkgs.nixlore.dev>
In-Reply-To: <387360.rc1986543464@nixpkgs.nixlore.dev>
References: <387360@nixpkgs.nixlore.dev> <387360.rc1986543464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387360#discussion_r1988223465
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
> @@ -15,13 +15,13 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "sioyek";
> -  version = "2.0.0-unstable-2025-02-20";
> +  version = "sioyek3-alpha0-unstable-2025-03-05";

The notifications were nice but they're a bit noisy... I don't think we need to bump that frequently. Every ~few months, maybe more frequently if there are big changes sounds reasonable to me. I track the development branch ~monthly on my [personal config](https://github.com/stephen-huan/nixos-config/blob/8ccc5afc7ef61537ed7ec6715d10504103344117/overlays/sioyek.nix) anyways.
