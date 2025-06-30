From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpd-rs: 1.5.0 -> 1.6.0
Date: Mon, 30 Jun 2025 10:14:23 +0000
Message-ID: <421181.rc2174726274@nixpkgs.nixlore.dev>
In-Reply-To: <421181.rc2174603184@nixpkgs.nixlore.dev>
References: <421181@nixpkgs.nixlore.dev> <421181.rc2174603184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421181#discussion_r2174726274
X-GitHub-Login: fpletz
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

Yup, the tests seem better now. I've done some rebuilds and they were fine. Let's see how they are doing in our CI. :smile:
