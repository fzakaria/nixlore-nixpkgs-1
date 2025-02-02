From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydra-check: 2.0.1 -> 2.0.3
Date: Sun, 02 Feb 2025 17:06:10 +0000
Message-ID: <378570.c2629474501@nixpkgs.nixlore.dev>
In-Reply-To: <378570@nixpkgs.nixlore.dev>
References: <378570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378570#issuecomment-2629474501
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh shoot I messed up again... Forgot to bump the version number in `Cargo.toml`... Fixing it in https://github.com/nix-community/hydra-check/pull/64, will merge and release `v2.0.3` once CI is green. **Update:** done, replaced `v2.0.2` with a new `v2.0.3`, should work now!
