From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: fix darwin SDK lookup
Date: Wed, 05 Feb 2025 22:46:47 +0000
Message-ID: <376427.c2638207647@nixpkgs.nixlore.dev>
In-Reply-To: <376427@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427#issuecomment-2638207647
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master and updated xcode-select substitution not to use the absolute store path but just "xcode-select" so we do the same as the upstream fix at https://github.com/ziglang/zig/pull/22611, combined with xcbuild (which provides xcode-select) added to both zig's own native build inputs and to zig-hook's propagated inputs.
