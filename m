From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sogo: 5.11.0 -> 5.11.2
Date: Sun, 03 Nov 2024 09:17:52 +0000
Message-ID: <349490.rc1826937459@nixpkgs.nixlore.dev>
In-Reply-To: <349490.rc1825699148@nixpkgs.nixlore.dev>
References: <349490@nixpkgs.nixlore.dev> <349490.rc1825699148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349490#discussion_r1826937459
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sope/default.nix b/pkgs/development/libraries/sope/default.nix
> @@ -59,6 +51,6 @@ gnustep.stdenv.mkDerivation rec {
>      license = licenses.publicDomain;
>      homepage = "https://github.com/inverse-inc/sope";
>      platforms = platforms.linux;
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ jceb ];

Done.
