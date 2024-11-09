From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmena: 0.4.0 -> 0.4.0-unstable-2024-11-08
Date: Sat, 09 Nov 2024 00:40:46 +0000
Message-ID: <354404.c2465945385@nixpkgs.nixlore.dev>
In-Reply-To: <354404@nixpkgs.nixlore.dev>
References: <354404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354404#issuecomment-2465945385
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unreleased and I would actually prefer that this is _not_ added to nixpkgs. `colmenaHive` and `--experimental-flake-eval` are still considered unstable (the `v0.20241006` version conveys this).

If you are using the undocumented `colmenaHive` interface in the released version, please pin your Colmena input to a specific commit instead.
