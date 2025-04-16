From: "mabl" <mabl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperhdr: 20.0.0.0 -> 21.0.0.0
Date: Wed, 16 Apr 2025 04:54:32 +0000
Message-ID: <398965.rc2046064471@nixpkgs.nixlore.dev>
In-Reply-To: <398965.patch.d4fd88cf17d3@nixpkgs.nixlore.dev>
References: <398965@nixpkgs.nixlore.dev> <398965.patch.d4fd88cf17d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398965#discussion_r2046064471
X-GitHub-Login: mabl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -13,6 +14,7 @@
>    qt6Packages,
>    qmqtt,
>    xz,
> +  sdbus-cpp,

I think `sdbus-cpp_2` is needed here.
