From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig
Date: Wed, 13 Nov 2024 12:09:31 +0000
Message-ID: <353702.c2473431954@nixpkgs.nixlore.dev>
In-Reply-To: <353702@nixpkgs.nixlore.dev>
References: <353702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353702#issuecomment-2473431954
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hydra-check` can help you narrow it down. In this case it would be the last commit before the https://github.com/NixOS/nixpkgs/pull/348827 `staging-next` cycle was merged, containing https://github.com/NixOS/nixpkgs/pull/346043. OTOH, that fixed much more than it broke on macOS.
