From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: remove `nix search` warning spam
Date: Sun, 18 May 2025 12:40:06 +0000
Message-ID: <407904.r2848932771@nixpkgs.nixlore.dev>
In-Reply-To: <407904@nixpkgs.nixlore.dev>
References: <407904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407904#pullrequestreview-2848932771
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks great, thank you. I will try to be diligent about using `lib.warnOnInstantiate` going forward. FWIW, the warning for CUDA will be harder to deal with since there’s all sorts of stuff in that attribute set; I guess we might need some kind of automated thing that adds `lib.warnOnInstantiate` to derivations and `lib.warn` to everything else.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
