From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf2 2.2.0 update
Date: Thu, 31 Jul 2025 16:27:50 +0000
Message-ID: <318618.rc2245853164@nixpkgs.nixlore.dev>
In-Reply-To: <318618.rc2245177718@nixpkgs.nixlore.dev>
References: <318618@nixpkgs.nixlore.dev> <318618.rc2245177718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318618#discussion_r2245853164
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/iperf/3.nix b/pkgs/tools/networking/iperf/3.nix
> @@ -35,5 +35,9 @@ stdenv.mkDerivation rec {
>      platforms = platforms.unix;
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ fpletz ];
> +
> +    # prioritize iperf2

iperf2 is more advanced than iperf3
https://iperf2.sourceforge.io/IperfCompare.html
