From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: cargo test is now called with the same environment variables as cargo build
Date: Fri, 11 Oct 2024 05:35:36 +0000
Message-ID: <298108.c2406586837@nixpkgs.nixlore.dev>
In-Reply-To: <298108@nixpkgs.nixlore.dev>
References: <298108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298108#issuecomment-2406586837
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Bisect says [683f97e](https://github.com/NixOS/nixpkgs/commit/683f97e3781356b3e8251d0ab5e5906c4cdd4ded) `rustPlatform: cargo test is now called with the same environment variables as cargo buil` broke `rust-cbindgen` in `staging`
> 
> Also, just out of curiosity: how do you know about `staging` breakages so fast? Is there an hydra instance currently running on it?

No hydra I'm aware of. I occasionally try to build my local `system` against `staging` to catch early regressions and to test local changes.
