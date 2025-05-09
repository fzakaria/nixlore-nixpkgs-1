From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.11.8 -> 0.11.9, exclude ty crate tests
Date: Fri, 09 May 2025 18:53:13 +0000
Message-ID: <405660.c2867613697@nixpkgs.nixlore.dev>
In-Reply-To: <405660@nixpkgs.nixlore.dev>
References: <405660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405660#issuecomment-2867613697
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure of `smolagents` on `aarch64-darwin` matches the same failure for `x86_64-darwin` [here](https://hydra.nixos.org/build/296857639), so it seems this update has no effect thereupon.
