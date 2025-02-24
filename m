From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: use Python 3.12
Date: Mon, 24 Feb 2025 12:12:01 +0000
Message-ID: <383681.r2636897075@nixpkgs.nixlore.dev>
In-Reply-To: <383681@nixpkgs.nixlore.dev>
References: <383681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383681#pullrequestreview-2636897075
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested `hplipWithPlugin` on x86-64 with a HP LaserJet 1000 printer, after cherry-picking onto [a recent `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/32fb99ba93fea2798be0e997ea331dd78167f814): Package builds fine, NixOS loads firmware into printer as soon as printer is connected via USB, prints beautiful test page.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
