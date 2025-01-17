From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-expand (aarch64-darwin)
Date: Fri, 17 Jan 2025 14:59:56 +0000
Message-ID: <374458.c2598553728@nixpkgs.nixlore.dev>
In-Reply-To: <374458@nixpkgs.nixlore.dev>
References: <374458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374458#issuecomment-2598553728
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the updated cargo-expand upgrades bat to 0.25: https://github.com/dtolnay/cargo-expand/commit/e6d3b96355f16057bbc92a740c29e5df3a14904c

Here is the directory that is `file not found`ing: https://github.com/sharkdp/bat/tree/33aabc696a5c958f1f7c655c9464ae13dfc5c24a/src/syntax_mapping/builtins/macos
