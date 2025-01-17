From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-expand (aarch64-darwin)
Date: Fri, 17 Jan 2025 15:22:01 +0000
Message-ID: <374458.c2598599200@nixpkgs.nixlore.dev>
In-Reply-To: <374458@nixpkgs.nixlore.dev>
References: <374458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374458#issuecomment-2598599200
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the bat build script is crashing here: https://github.com/sharkdp/bat/blob/33aabc696a5c958f1f7c655c9464ae13dfc5c24a/build/syntax_mapping.rs#L240
