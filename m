From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 0.1.1 -> 0.1.2
Date: Sat, 17 Feb 2024 23:55:44 +0000
Message-ID: <289578.c1950581201@nixpkgs.nixlore.dev>
In-Reply-To: <289578@nixpkgs.nixlore.dev>
References: <289578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289578#issuecomment-1950581201
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to use the `niri` package from `nixpkgs` as the default for my module, to benefit from caching capabilities of nixpkgs. But, it currently doesn't handle `resources/` at all. Could you implement this? Here's how i do it: https://github.com/sodiboo/niri-flake/blob/a242626ab62f5deb2f4ee77a30c158b21bd279df/flake.nix#L91-L105
