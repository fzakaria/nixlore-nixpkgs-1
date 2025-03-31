From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_11: mark as broken
Date: Mon, 31 Mar 2025 21:21:42 +0000
Message-ID: <394996.c2767428286@nixpkgs.nixlore.dev>
In-Reply-To: <394996@nixpkgs.nixlore.dev>
References: <394996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394996#issuecomment-2767428286
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is the plan once zon2nix has a new update. Currently not available to try and push PR's to resolve the current round of issues.

Why not use zon2nix without a tag? Is it broken in the current state? Just call it "0.2.0-unstable0". I don't see why it should block removing zig 0.11, especially given that we have around 8 days until the breaking changes freeze
