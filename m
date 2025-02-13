From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wesnoth: fix darwin and LLVM 19 compatibility
Date: Thu, 13 Feb 2025 01:47:13 +0000
Message-ID: <381227.r2613624884@nixpkgs.nixlore.dev>
In-Reply-To: <381227@nixpkgs.nixlore.dev>
References: <381227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381227#pullrequestreview-2613624884
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me. I did notice that this won't support `nix run`, and I have seen some macOS app PRs recently that add a little shim in `$out/bin` that launches the app. Up to you whether you want to include one or not — I suspect that it's rare for anyone to try to `nix run` this package anyway

Reviewed-by: Samasaur1 <Samasaur1@users.noreply.github.com>
