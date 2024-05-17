From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collision: fix build, update
Date: Fri, 17 May 2024 07:19:04 +0000
Message-ID: <312290.r2062467101@nixpkgs.nixlore.dev>
In-Reply-To: <312290@nixpkgs.nixlore.dev>
References: <312290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312290#pullrequestreview-2062467101
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think we shouldn't use gi-crystal package, we should build gi-crystal from shard.
Also you need to add `gnome.nautilus-python` and `python3.pkgs.pygobject3` to the buildInputs and install nautilus extension like [this](https://github.com/NixOS/nixpkgs/blob/880f3a1e16c3a39417ea6631e1e21584f552103b/pkgs/applications/misc/collision/default.nix#L60)
