From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin"
Date: Fri, 21 Mar 2025 00:16:38 +0000
Message-ID: <391475.r2704416066@nixpkgs.nixlore.dev>
In-Reply-To: <391475@nixpkgs.nixlore.dev>
References: <391475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391475#pullrequestreview-2704416066
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I would have no issues with the original PR if it was exposed as an override, even if it was opt-out rather than opt-in. But especially because it is applied unconditionally to every build variant under darwin, I agree this needs to be reworked.

Reviewed-by: sielicki <sielicki@users.noreply.github.com>
