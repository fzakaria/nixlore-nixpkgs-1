From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.torch: 2.6.0 -> 2.7.0
Date: Tue, 06 May 2025 20:38:42 +0000
Message-ID: <401807.c2855918227@nixpkgs.nixlore.dev>
In-Reply-To: <401807@nixpkgs.nixlore.dev>
References: <401807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401807#issuecomment-2855918227
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Let's mark it as broken (it was not even evaluating before). I think we should be able to merge this now.

torchWithRocm was building fine for 2.5.1 few weeks ago -> https://hydra.nixos.org/build/295469404

it is worth fixing imo, but yeah, not my topmost priority at the moment, either 

> -> CORRECTION: We should merge this **after the 25.05 branch-off**.

ACK

Great work on the PR, so far it is building on all platforms I tried (modulo ROCm).
