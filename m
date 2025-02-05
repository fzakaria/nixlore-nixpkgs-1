From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 20:43:23 +0000
Message-ID: <376988.c2637982519@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637982519
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think fixing all uses of `==` on systems turns this from a relatively small‐scope project into a big one. I think the general plan has been in the direction of making systems more amenable to direct comparison rather than less, e.g. by [evicting functions](https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1607132648).
