From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sat, 15 Jun 2024 19:55:57 +0000
Message-ID: <317959.c2170613376@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2170613376
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, @Aleksanaa, for chiming in with helpful feedback, very much appreciated, :pray:

> Is there any reason for us to do this?

To keep the description succinct and concise and free from words that provide no additional meaning.

> Is there any prior context for adding this rule here?

[OpenBSD's Porting Guide (see 18.)](https://www.openbsd.org/faq/ports/guide.html) shares similar recommendations as the the nixpkgs' `pkgs/README.md` and recommends to **_"remove the article altogether:"_**

> _Add COMMENT in Makefile. COMMENT is a SHORT one-line description of the port (max. 60 characters). Do NOT include the package name (or version number of the software) in the comment. Do NOT start with an uppercase letter unless semantically significant, and do NOT end with a period. DON'T EVER START WITH AN INDEFINITE ARTICLE SUCH AS "a" or "an" - **remove the article altogether.**_ 

> The latter seems even less clear: is this an official/standard/only implementation, or just an implementation?

If it is an official or standard implementation the description should include that adjective, if no such adjective is present one can safely assume it is just an implementation.

> you should not modify the document and perform treewide changes in one commit.

So one commit for the doc change and one for the treewide application?

> I found some changes that were obviously not completed by this command

Which examples did you find?

> how do I ensure that all the modifications in your commit (which contains thousands of files and can even freeze Firefox when browsing online) are reliable

Unfortunately I do not have a good answer for that from the top of my head. Let me give it some thought.

> You have not modified the corresponding part in the nixpkgs manual

Apologies for that I thought the `pkgs/README.md` was the authoritative source and I'll gladly create a follow-up PR to remedy the shortcoming(s) of this PR.

Hopefully I've addressed all your comments and concerns, in case I something left out, please let me know.
