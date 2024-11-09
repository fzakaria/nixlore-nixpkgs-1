From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sogo: 5.11.0 -> 5.11.2
Date: Sat, 09 Nov 2024 04:23:07 +0000
Message-ID: <349490.rc1835272512@nixpkgs.nixlore.dev>
In-Reply-To: <349490.rc1825699148@nixpkgs.nixlore.dev>
References: <349490@nixpkgs.nixlore.dev> <349490.rc1825699148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349490#discussion_r1835272512
X-GitHub-Login: khaneliman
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

This commit title makes it sound like you are adding yourself to the maintainers list for nixpkgs. You'd want it to be specific to this package.
