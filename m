From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Mon, 17 Jun 2024 07:22:43 +0000
Message-ID: <310617.rc1642303056@nixpkgs.nixlore.dev>
In-Reply-To: <310617.rc1641609284@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.rc1641609284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1642303056
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/babeltrace/default.nix b/pkgs/development/tools/misc/babeltrace/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {

I reformatted it as last commit (no time for resolving conflicts right now :-). 

Also, is there any advantage of adding the `finalAttrs` parameter if it is not used in the actual Nix expression? I don't think so and I believe that it makes evaluation a bit slower.
