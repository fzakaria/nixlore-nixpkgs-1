From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] **/README.md: one sentence per line
Date: Sun, 29 Jun 2025 17:41:11 +0000
Message-ID: <421062.c3016909041@nixpkgs.nixlore.dev>
In-Reply-To: <421062@nixpkgs.nixlore.dev>
References: <421062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421062#issuecomment-3016909041
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also wondering if this is something that can be automated/enforced using treefmt, at some point? 🤔
> 
> Although, auto-formatting markdown isn't easy... Maybe we could use pandoc's lua filters to ensure we only check _paragraphs_ and ignore code-blocks (etc)? Or maybe there's an existing sentence-per-line formatter out there?

Related PR / discussion: https://github.com/NixOS/nixpkgs/pull/406256#discussion_r2122790235

> Would it be worth adding the change to git-blame-ignore-revs? If so, maybe squashing into a single `treewide` would make sense.

Oh yeah, will do.

> If you used a command to do this

Nope, all manual labour.
