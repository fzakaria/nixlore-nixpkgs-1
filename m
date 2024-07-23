From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-cli: fix hash missmatch
Date: Tue, 23 Jul 2024 19:45:00 +0000
Message-ID: <329368.r2194924482@nixpkgs.nixlore.dev>
In-Reply-To: <329368@nixpkgs.nixlore.dev>
References: <329368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329368#pullrequestreview-2194924482
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hash matches `nix hash to-sri --type sha256 $(nix-prefetch-url --unpack https://github.com/smallstep/cli/archive/refs/tags/v0.27.2.tar.gz)`

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
