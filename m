From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0-unstable-2025-02-20 -> sioyek3-alpha0-unstable-2025-03-05
Date: Tue, 11 Mar 2025 00:55:57 +0000
Message-ID: <387360.rc1988205071@nixpkgs.nixlore.dev>
In-Reply-To: <387360.rc1986543464@nixpkgs.nixlore.dev>
References: <387360@nixpkgs.nixlore.dev> <387360.rc1986543464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387360#discussion_r1988205071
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

Should we disable nix-update in the next version bump until this is resolved?
