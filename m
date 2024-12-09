From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] golden-cheetah-bin: 3.6 -> 3.7DEV2410, add darwin
Date: Mon, 09 Dec 2024 01:05:12 +0000
Message-ID: <363290.rc1875133484@nixpkgs.nixlore.dev>
In-Reply-To: <363290.patch.c9448252dd3c@nixpkgs.nixlore.dev>
References: <363290@nixpkgs.nixlore.dev> <363290.patch.c9448252dd3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363290#discussion_r1875133484
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golden-cheetah-bin/package.nix b/pkgs/by-name/go/golden-cheetah-bin/package.nix

It'd be nice to split the expressions for Darwin and Linux. [Spotify](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sp/spotify/package.nix) does this for example
