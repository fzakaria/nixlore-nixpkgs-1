From: "yannickulrich" <yannickulrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] normaliz: init at 3.10.1
Date: Fri, 16 Feb 2024 09:15:09 +0000
Message-ID: <272530.rc1492173123@nixpkgs.nixlore.dev>
In-Reply-To: <272530.rc1457222471@nixpkgs.nixlore.dev>
References: <272530@nixpkgs.nixlore.dev> <272530.rc1457222471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272530#discussion_r1492173123
X-GitHub-Login: yannickulrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/normaliz/package.nix b/pkgs/by-name/no/normaliz/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    autoreconfHook
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.normaliz.uni-osnabrueck.de/";
> +    description = "An open source tool for computations in affine monoids, vector configurations, lattice polytopes, and rational cones";
> +    maintainers = with maintainers; [ yannickulrich ];
> +    platforms = platforms.linux;

Yes, normaliz runs on other platforms as well. I was reluctant to just add them as I can't test them properly. I've added this now as per your suggestion
