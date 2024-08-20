From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Tue, 20 Aug 2024 17:58:13 +0000
Message-ID: <335342.c2299431381@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2299431381
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest Nix 2.24.3 has not resolved the issue described in https://github.com/cachix/devenv/issues/1364 ~~(might be related to https://github.com/NixOS/nix/issues/11258, but unsure)~~. I hope this problem can be addressed and fixed before the merge.

I am locking my Nix version to 2.23 to workaround the issue.
