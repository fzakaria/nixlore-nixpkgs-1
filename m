From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpd-rs: 1.5.0 -> 1.6.0
Date: Mon, 30 Jun 2025 09:11:56 +0000
Message-ID: <421181.rc2174603184@nixpkgs.nixlore.dev>
In-Reply-To: <421181.patch.1f73b45f6cfe@nixpkgs.nixlore.dev>
References: <421181@nixpkgs.nixlore.dev> <421181.patch.1f73b45f6cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421181#discussion_r2174603184
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
> @@ -39,14 +39,6 @@ rustPlatform.buildRustPackage rec {
>      source utils/generate-man.sh
>    '';
>  
> -  # lots of flaky tests
> -  doCheck = false;

Are tests better now?
