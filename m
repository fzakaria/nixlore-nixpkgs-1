From: "dg0yt" <dg0yt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openorienteering-mapper: fix build on darwin
Date: Fri, 21 Feb 2025 06:43:03 +0000
Message-ID: <383469.rc1964935427@nixpkgs.nixlore.dev>
In-Reply-To: <383469.rc1964933381@nixpkgs.nixlore.dev>
References: <383469@nixpkgs.nixlore.dev> <383469.rc1964933381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383469#discussion_r1964935427
X-GitHub-Login: dg0yt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openorienteering-mapper/package.nix b/pkgs/by-name/op/openorienteering-mapper/package.nix
> @@ -31,6 +31,11 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/OpenOrienteering/mapper/commit/bc52aa567e90a58d6963b44d5ae1909f3f841508.patch";
>        hash = "sha256-pQzw2EfVay+0GOtIbh1KJOkILcj5LRMzmMYy9q+abK4=";
>      })
> +    # https://github.com/OpenOrienteering/mapper/issues/2334
> +    (fetchpatch {
> +      url = "https://github.com/dg0yt/mapper/commit/5e8bebcc7860ce0b2c9802591a806b294761c0aa.patch";

(FTR that branch this commit belongs to was already deleted days ago. What else can I do to stop premature adoption?)
