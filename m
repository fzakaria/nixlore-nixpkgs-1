From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 17:19:21 +0000
Message-ID: <341058.c2422916967@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#issuecomment-2422916967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> didn't test them

If they're buildable, then at least the `diskSize` isn't off by 3 orders of magnitude, e.g. MiB <-> GiB, so that's already pretty good.
It's unlikely that you're altering contents, but to make sure, you could check `nix-diff $(nix-instantiate ...before...) $(nix-instantiate ...after...)` to see that the image builds are identical or equivalent.
