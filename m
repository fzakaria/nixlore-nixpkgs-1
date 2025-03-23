From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "treewide: drop copumpkin from maintainers"
Date: Sun, 23 Mar 2025 17:24:29 +0000
Message-ID: <392440.c2746323186@nixpkgs.nixlore.dev>
In-Reply-To: <392440@nixpkgs.nixlore.dev>
References: <392440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392440#issuecomment-2746323186
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree that @copumpkin is unlikely to respond, as I think he has moved on from the project, I think it is better not to set the precedent that changes that violate multiple guidelines and override a previous decision about the PR without justification are allowed to stand. The original PR is far from urgent and doesn’t result in any functional improvement, so there is no real downside to reverting and reopening it, and our practices aren’t worth much if we let this kind of thing slide. (In general though, reverts when a problem arises are cheap and I think we should do more of them. Rolling back quickly is usually the safest option for all kinds of issues.)
