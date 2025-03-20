From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin"
Date: Thu, 20 Mar 2025 22:41:50 +0000
Message-ID: <391475.c2741823205@nixpkgs.nixlore.dev>
In-Reply-To: <391475@nixpkgs.nixlore.dev>
References: <391475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391475#issuecomment-2741823205
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Counterpoint - some other sources _do_ provide `FD_SETSIZE` and people seem not to complain, e.g. https://github.com/d12frosted/homebrew-emacs-plus.

While I agree that raising the limit isn't the same as actually solving the issue, the solution-solution needs to happen upstream and until that happens, raising limit can be good enough and practical enough so that people don't end up frustrated.
