From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Sun, 18 Jan 2026 02:54:19 +0000
Message-ID: <410741.c3764804127@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3764804127
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry if I'm resurrecting a stale issue.

> While not specific to issues, something we could consider adopting is https://xeiaso.net/notes/2025/assisted-by-footer/, requiring a commit footer to tag AI assistance in PRs. This way, AI-generated code can be identified more easily. It's not foolproof, of course, but doing these sorts of things automatically is a good idea.

As a semi-frequent reviewer I'd absolutely love something like this (and ideally an associated `llm-assisted` or similar auto-applied label), I'd personally much rather spend my time reviewing fully human-created PRs than wading through LLM code. The past few weeks or so in particular I've been noticing quite a few more clearly LLM-generated PRs (though I don't want to name names).

I also completely agree with everything @normalcea said - migrating away from GitHub has been discussed in #41448 and elsewhere already, but I think it's also still something really worth considering. A fully independent `git.nixos.org` Forgejo instance would be amazing.
