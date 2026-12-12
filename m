From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Sat, 12 Dec 2026 01:50:24 +0000
Message-ID: <600199.c7641672892@nixpkgs.nixlore.dev>
In-Reply-To: <600199@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#issuecomment-7641672892
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212015024.ZMaJbTExARoaQSoNE0Z8D1wTp4DDK9pQ_E3PXPnt620@z>

@Guelakais You _have_ to tone it down and stop being so condescending to people in reviews. 

> When I say that you should write `tag` there, you write `tag`. A `rev` would point to a specific commit, and that’s not what this is. This is a release tag, which is why it says `tag`. Period.

> Tell you what, let me break it down for you again. This might be your first time encountering Nix, after all.

> However, since you refuse to include `finalAttrs`—which is standard practice—and tried to mess with me over every single empty line (even though I had explicitly pointed them out using code snippets), you are now going to create a `meta.downloadPage` instead. Now it's a requirenment. Just like the other stuff I’ve marked.

What makes you think that accusing the author of trying to "mess with you" over trivial suggestions and then making `meta.downloadPage` a requirement, as some form of _punishment_, is in any way acceptable?

> Are you trying to troll me? Blank lines make code easier to read. I don’t see why this is even up for debate.

> Seriously. Trolling me over every. single. blank line. That you have to insert. The blank line goes there. -> Than it's resolved.

> There needs to be a blank line here. Just stop arguing with me about such trivial details. You’re not going to get your way regardless. If I don’t give my okay for this PR, it won’t get merged. That’s just how it is.

Completely setting aside you being rude for no reason here: Your personal preferences, such as on newlines, should pretty much never be blocking suggestions. At the very least since we have the ["insubstantial changes" section in `CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/fa634622b2f4310f34c243f371b5688d05acc3f7/CONTRIBUTING.md#a-reviewer-requested-a-bunch-of-insubstantial-changes), contributors are empowered to push back on this, for good reason.

Also, I can't help but see the irony in "There needs to be a blank line here. Just stop arguing with me about such trivial details."

> If I don’t give my okay for this PR, it won’t get merged. That’s just how it is.

And no, this is _not_ just how it is. Merging this PR is _not_ contingent on your approval. Stop portraying yourself as a gatekeeper here. Your review is input like anyone else's.

> add everything inside the `buildInputs` to the `dependencies`. At source, they're the same and dependencies is part of the pythonModules naming

This is also just utterly wrong advice. Despite the author of this PR asking you about it and even linking the correct documentation, you've insisted that the author implement your suggestion. As the author of the PR correctly pointed out, `dependencies` is for Python runtime dependencies. Besides, `dependencies` maps to `propagatedBuildInputs`, not `buildInputs`.

---

This is [not the](https://github.com/NixOS/nixpkgs/pull/398799#issuecomment-2815397875) [first](https://github.com/NixOS/nixpkgs/pull/301782#issuecomment-4019169549) [time](https://github.com/NixOS/nixpkgs/pull/600240#discussion_r4885522264) you've been called out on this and I'm tired of seeing it.

Please, just be nice to people. Assume good faith. Check the documentation before insisting on something. Consider linking the relevant parts in your review comments to explain why the changes you're requesting are needed. Maybe reconsider the next time someone pushes back on one of your reviews.

@Bailey-Moir Sorry you had to deal with this. I'll follow up with a review soon.
