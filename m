From: "djgoku" <djgoku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin"
Date: Fri, 21 Mar 2025 03:33:26 +0000
Message-ID: <391475.c2742160893@nixpkgs.nixlore.dev>
In-Reply-To: <391475@nixpkgs.nixlore.dev>
References: <391475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391475#issuecomment-2742160893
X-GitHub-Login: djgoku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would have no issues with the original PR if it was exposed as an override, even if it was opt-out rather than opt-in. But especially because it is applied unconditionally to every build variant under darwin, I agree this needs to be reworked. 

I’ll consider an override, but after this conversation, I’m also exploring alternative methods to achieve my desired outcome without directly modifying nixpkgs or emacs-overlay.
