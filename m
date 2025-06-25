From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kbd: split man & scripts outputs
Date: Wed, 25 Jun 2025 16:25:36 +0000
Message-ID: <417804.rc2167134701@nixpkgs.nixlore.dev>
In-Reply-To: <417804.patch.298d39ede3dd@nixpkgs.nixlore.dev>
References: <417804@nixpkgs.nixlore.dev> <417804.patch.298d39ede3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417804#discussion_r2167134701
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
> @@ -31,6 +32,8 @@ stdenv.mkDerivation rec {
>      "out"
>      "vlock"
>      "dev"
> +    "unicodeScripts"

I think we should be more generic here and just call this `scripts`. We will need to do this for a lot more packages to achieve a the bashless actvation as described here: https://discourse.nixos.org/t/transforming-global-software-distribution-with-nixpkgs/64989

Having a consistently named output for scripts seems much better to me.
