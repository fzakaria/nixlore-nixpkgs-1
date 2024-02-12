From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 12 Feb 2024 11:38:11 +0000
Message-ID: <286522.c1938512425@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1938512425
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K1aymore [In the testing repo](https://github.com/nix-community/kde2nix/issues/20) we got a couple of working snippets going. If someone wants to experiment with code that will most likely be deliberately broken within a year, copying a snippet like that into your config is fine (and building it does not take much time either).

However pushing that layer to nixpkgs proper would suggest a much higher degree of stability and longevity than is reasonable. This layer is NOT needed once the wayland color management protocol is actually finalized and mesa advertises support for the HDR colorspaces (nb: mesa already supports the extension needed for this, just not the specific colorspace names). Moreover the branch you linked is using the "proprietary" "frog color management protocol" that only exists for experimentation (and steam deck) reasons and I'm quite sure it will be removed entirely from kwin as soon as the official protocol comes around.
