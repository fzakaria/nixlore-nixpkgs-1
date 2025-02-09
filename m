From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk-11.0: drop llvm 12
Date: Sun, 09 Feb 2025 20:35:13 +0000
Message-ID: <379275.r2604452627@nixpkgs.nixlore.dev>
In-Reply-To: <379275@nixpkgs.nixlore.dev>
References: <379275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379275#pullrequestreview-2604452627
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a compatibility stub for users of the legacy `darwin.apple_sdk_11_0.*` API. The `inherit` shouldn’t be removed until `llvmPackages_12` itself is.
