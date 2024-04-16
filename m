From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fixup-yarn-lock: split out from prefetch-yarn-deps
Date: Tue, 16 Apr 2024 18:21:39 +0000
Message-ID: <281902.r2004334111@nixpkgs.nixlore.dev>
In-Reply-To: <281902@nixpkgs.nixlore.dev>
References: <281902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281902#pullrequestreview-2004334111
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ideally common.js and yarn-lockfile.js could come from a common derivation, but I don't have the spoons to properly review this right and having it is strictly still better than not due to the mentioned closure issues

So I'll approve this. If you've ensured no build regressions or recent introductions of fixup-yarn-lock usage since last rebase that would need updating, then feel free to send this

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
