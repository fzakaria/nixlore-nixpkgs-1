From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Sun, 29 Jun 2025 16:24:21 +0000
Message-ID: <419604.c3016830591@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3016830591
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the hash of `opencode-node-modules` changes sometimes, though the exact reason is unclear to me. I encountered this myself and had to update the hash multiple times during testing.

It might be related to the system architecture. For reference, I built on both `aarch64-darwin` and `aarch64-linux`. Could you let me know which system you’re building on? That might help us pinpoint the cause.
