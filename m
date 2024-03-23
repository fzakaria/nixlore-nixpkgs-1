From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: fix vendor hash
Date: Sat, 23 Mar 2024 00:34:27 +0000
Message-ID: <298205.r1956184154@nixpkgs.nixlore.dev>
In-Reply-To: <298205@nixpkgs.nixlore.dev>
References: <298205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298205#pullrequestreview-1956184154
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran `NIXPKGS_ALLOW_UNFREE=1 nix build --impure 'github:mjm/nixpkgs?ref=vault-vendor-hash#vault'` and it built successfully. This fixes https://github.com/NixOS/nixpkgs/pull/292848#issuecomment-2016003579 for me, thanks!

Reviewed-by: CobaltCause <CobaltCause@users.noreply.github.com>
