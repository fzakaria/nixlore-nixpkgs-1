From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: be extremely principled about cross builds
Date: Sun, 17 Nov 2024 20:43:09 +0000
Message-ID: <356769.c2481544110@nixpkgs.nixlore.dev>
In-Reply-To: <356769@nixpkgs.nixlore.dev>
References: <356769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356769#issuecomment-2481544110
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First impressions: This looks significantly more correct. I’m still sceptical of the weird `llvmPackages` override in `1_82.nix`. I’m still sceptical of the remaining `targetPlatform` conditionals. I hope that the Darwin conditionals are unneeded, and can builds on Darwin as required. Will try to take a more detailed look later if nobody with deeper Rust/cross knowledge does.
