From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rehex: fix darwin
Date: Sat, 26 Oct 2024 12:23:08 +0000
Message-ID: <351339.r2397238088@nixpkgs.nixlore.dev>
In-Reply-To: <351339@nixpkgs.nixlore.dev>
References: <351339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351339#pullrequestreview-2397238088
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds successfully on `x86_64-darwin`. Seems like upstream set `-liconv` in their dependency‐building script rather than their Makefile…

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
