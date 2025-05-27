From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llhttp: 9.2.1 -> 9.3.0
Date: Tue, 27 May 2025 09:54:08 +0000
Message-ID: <406115.rc2108757253@nixpkgs.nixlore.dev>
In-Reply-To: <406115.rc2105948916@nixpkgs.nixlore.dev>
References: <406115@nixpkgs.nixlore.dev> <406115.rc2105948916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406115#discussion_r2108757253
X-GitHub-Login: aduh95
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

Should we move forward with that plan? I haven't seen any objections and I'm eager to see this landed.
