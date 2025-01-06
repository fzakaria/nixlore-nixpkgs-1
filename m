From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptDES: fix build
Date: Mon, 06 Jan 2025 07:57:49 +0000
Message-ID: <369877.rc1903795339@nixpkgs.nixlore.dev>
In-Reply-To: <369877.rc1903346420@nixpkgs.nixlore.dev>
References: <369877@nixpkgs.nixlore.dev> <369877.rc1903346420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369877#discussion_r1903795339
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -5018,6 +5018,10 @@ with self; {
>        url = "mirror://cpan/authors/id/D/DP/DPARIS/Crypt-DES-2.07.tar.gz";
>        hash = "sha256-LbHrtYN7TLIAUcDuW3M7RFPjE33wqSMGA0yGdiHt1+c=";
>      };
> +    patches = [

oop, missed that, sorry
should really get around to setting up editorconfig in helix...
