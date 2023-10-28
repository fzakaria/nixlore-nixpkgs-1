From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: fix failing build
Date: Sat, 28 Oct 2023 08:58:46 +0000
Message-ID: <263548.c1783752754@nixpkgs.nixlore.dev>
In-Reply-To: <263548@nixpkgs.nixlore.dev>
References: <263548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263548#issuecomment-1783752754
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 263548` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.pywebview
- python310Packages.pywebview.dist

  4 packages built:

- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- python311Packages.pywebview
- python311Packages.pywebview.dist
