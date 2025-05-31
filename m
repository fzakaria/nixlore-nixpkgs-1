From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fx: 36.0.0 -> 36.0.3
Date: Sat, 31 May 2025 09:45:54 +0000
Message-ID: <410458.c2924807584@nixpkgs.nixlore.dev>
In-Reply-To: <410458@nixpkgs.nixlore.dev>
References: <410458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410458#issuecomment-2924807584
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I think version update + refactor should always be split into two commits. You can find some more discussion around it here: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2055743783 (and elsewhere in that PR, too).

Especially in this case I don't understand why the automated PR wasn't kept for the update (Edit: ah, it's a newer patch OK) and the refactor added separately - I don't see the connection between either of the two.

But the changes LGTM, so I won't block on that.
