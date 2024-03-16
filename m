From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.openllm-core.optional-dependencies.full: fix eval
Date: Sat, 16 Mar 2024 06:46:07 +0000
Message-ID: <296264.c2001874274@nixpkgs.nixlore.dev>
In-Reply-To: <296264@nixpkgs.nixlore.dev>
References: <296264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296264#issuecomment-2001874274
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I just try to list all the available `nixpkgs` attributes (usually for purposes of searching direct reverse dependencies of the packages): https://trofi.github.io/posts/309-listing-all-nixpkgs-packages.html

I'm using it's incremental form at https://github.com/trofi/nixpkgs-overlays/blob/main/lib/all-attrs-iter.bash to get to 4-5 depths levels like:

    $ ./all-attrs-iter.bash -I nixpkgs=~/n --arg maxDepth 5 --arg ignoreDrvAttrs false --arg verbose 3
