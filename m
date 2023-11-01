From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert NetworkManager to 1.42.8
Date: Wed, 01 Nov 2023 23:11:38 +0000
Message-ID: <263985.c1789815340@nixpkgs.nixlore.dev>
In-Reply-To: <263985@nixpkgs.nixlore.dev>
References: <263985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263985#issuecomment-1789815340
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the revert is the only acceptable choice for 23.11, but I don't love the idea of having to hold nm back after branch off in that situation.

There's a comment on the issue mentioning Plasma 6 has this resolved - I don't follow KDE at all, so I'd appreciate if someone could weigh in as to what the timeline is for it landing in nix? The comments indicate that this is a Qt 6 fix, rather than anything in plasma-nm, and I'm not sure how Qt and plasma versions are related, if at all.
