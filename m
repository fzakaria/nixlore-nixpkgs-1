From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: feishu
Date: Mon, 13 May 2024 16:31:00 +0000
Message-ID: <311368.c2108156916@nixpkgs.nixlore.dev>
In-Reply-To: <311368@nixpkgs.nixlore.dev>
References: <311368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311368#issuecomment-2108156916
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If upstream's CDN decides that people can only have a temporary link to their resources, there's nothing we can really do. Maybe tell people to download the .deb themselves and add that to the Nix store, à la [`requireFile`](https://nixos.org/manual/nixpkgs/unstable/#requirefile).
