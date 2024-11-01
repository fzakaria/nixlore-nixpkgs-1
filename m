From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sogo: 5.11.0 -> 5.11.2
Date: Fri, 01 Nov 2024 10:58:15 +0000
Message-ID: <349490.rc1825699148@nixpkgs.nixlore.dev>
In-Reply-To: <349490.r2409877278@nixpkgs.nixlore.dev>
References: <349490@nixpkgs.nixlore.dev> <349490.r2409877278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349490#discussion_r1825699148
X-GitHub-Login: itepastra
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

You should put this ik a commit before the update called `maintainers: add jceb`
