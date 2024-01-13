From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bmake updates
Date: Sat, 13 Jan 2024 22:24:18 +0000
Message-ID: <276934.c1890782924@nixpkgs.nixlore.dev>
In-Reply-To: <276934@nixpkgs.nixlore.dev>
References: <276934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276934#issuecomment-1890782924
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but why not just let the r-ryantm PR stay open? Two sequential bump commits doesn't really seem to add any value

To not lose track in things like regressions between versions.
Unfortunately (?) bmake is not such a case, however other examples like cmake and meson justify this to me.

Further, it can be useful for projects like [Nix Versions](https://lazamar.co.uk/nix-versions/).
