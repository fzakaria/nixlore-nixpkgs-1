From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: fix btrfs images
Date: Fri, 21 Mar 2025 19:00:21 +0000
Message-ID: <378579.c2744218421@nixpkgs.nixlore.dev>
In-Reply-To: <378579@nixpkgs.nixlore.dev>
References: <378579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378579#issuecomment-2744218421
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Electrostasy: Cross compilation doesn't get cached, because `binfmt` makes it non deterministic :sweat_smile: 

These days, i build a small image with reparted, using cross compilation, and then at runtime, will fetch packages from the cache.
