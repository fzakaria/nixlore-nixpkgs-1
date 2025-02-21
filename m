From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: handle specially-named tree-sitter grammars
Date: Fri, 21 Feb 2025 19:09:30 +0000
Message-ID: <383937.c2675337957@nixpkgs.nixlore.dev>
In-Reply-To: <383937@nixpkgs.nixlore.dev>
References: <383937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383937#issuecomment-2675337957
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The underscores seem to be there solely to placate `nvim-treesitter` ([4623212](https://github.com/NixOS/nixpkgs/commit/46232128d2635dcc1852f1bf163412b695d93ff7)).

I do not think this commit has anything to do the [issue](https://github.com/NixOS/nixpkgs/issues/348933) this PR tries to solve because `withPlugins` modified by that PR is not used here.

This PR indeed works.  However, it looks more like an upstream (Emacs or markdown_inline tree-sitter) issue.  Can it be reproduced without Nixpkgs?  If so, it is better to report this issue to upstream and have it fixed there.
