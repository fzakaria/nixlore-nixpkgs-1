From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: handle specially-named tree-sitter grammars
Date: Sun, 23 Feb 2025 17:51:44 +0000
Message-ID: <383937.c2677007756@nixpkgs.nixlore.dev>
In-Reply-To: <383937@nixpkgs.nixlore.dev>
References: <383937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383937#issuecomment-2677007756
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ask Emacs upstream to invoke `treesit-parser-create` with the underscored name instead

If it is indeed an upstream issue, i.e., it can be reproduced without Nixpkgs, then it would be good to report it to Emacs (and cc related people such as author of markdown-ts-mode and author of Emacs treesit infra).

> go with something like the current PR

Even if it is an upstream issue, we probably should merge this PR now as a quick fix/workaround.

---

Thanks for those links.  They are very helpful for me knowing little about tree sitter to get an overview for this.
