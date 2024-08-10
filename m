From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Sat, 10 Aug 2024 17:12:02 +0000
Message-ID: <333660.c2282213341@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#issuecomment-2282213341
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although having said that, the number of rebuilds here really isn’t *that* bad. I’m running a `nixpkgs-review` on the AArch64 community builder and will report results afterwards. If the breakage is limited enough, we can maybe just flip over during the next `staging` cycle with no fallback.
