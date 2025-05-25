From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llhttp: 9.2.1 -> 9.3.0
Date: Sun, 25 May 2025 11:30:33 +0000
Message-ID: <406115.rc2106171803@nixpkgs.nixlore.dev>
In-Reply-To: <406115.rc2105948916@nixpkgs.nixlore.dev>
References: <406115@nixpkgs.nixlore.dev> <406115.rc2105948916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406115#discussion_r2106171803
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opendht/package.nix b/pkgs/by-name/op/opendht/package.nix
> @@ -30,6 +31,17 @@ stdenv.mkDerivation {
>      hash = "sha256-qErVKyZQR/asJ8qr0sRDaXZ8jUV7RaSLnJka5baWa7Q=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/savoirfairelinux/opendht/commit/2c26030108ede63e74efcc2d9c23ad47fdc8372e.patch?full_index=1";

Yes, that's a good plan.

I'm going to merge #410596 in 1-2 days (giving the maintainer some time to review). By the way, the master → staging merge can be done on demand by committers too.
