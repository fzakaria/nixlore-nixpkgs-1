From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: 23.6.1 -> 23.7.0
Date: Sat, 01 Feb 2025 21:53:11 +0000
Message-ID: <378075.rc1938352332@nixpkgs.nixlore.dev>
In-Reply-To: <378075.rc1938347340@nixpkgs.nixlore.dev>
References: <378075@nixpkgs.nixlore.dev> <378075.rc1938347340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378075#discussion_r1938352332
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
> @@ -11,11 +13,10 @@ let
> [...]
> -in
> -buildNodejs {
> +in buildNodejs {
>    inherit enableNpm;
> -  version = "23.6.1";
> -  sha256 = "fefa49dede8733018ada4e30f885808cc4e22167b8ae3233c6d6a23737aff76f";
> +  version = "23.7.0";
> +  sha256 = "8de192ef2fee2ee8a230dd8d0e9aee182ee9c9856ccdb5fd95188abe84f77242";

No, IMO we should keep using the hashes that are signed bv Node.js releasers (https://nodejs.org/en/blog/release/v23.7.0#shasums) unless we have a good reason to switch to something less verifiable.
