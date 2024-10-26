From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `lib.attrsets.collect'`
Date: Sat, 26 Oct 2024 10:44:56 +0000
Message-ID: <342330.c2439486720@nixpkgs.nixlore.dev>
In-Reply-To: <342330@nixpkgs.nixlore.dev>
References: <342330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342330#issuecomment-2439486720
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you tell me a bit more about the use case of this? Would be great to have some links to code where this could be used :)

I imagine it would be most useful for collecting leaf nodes for freeform trees. The current usecase I have for this is #342372, where I want to collect warnings and assertions from a freeform tree and include the names of the warnings / assertions that trigger in the error message. It could be used for similar purposes in places where we already use `lib.collect`, for providing better error messages or just transforming a settings tree into a list of paths. I unfortunately don't have any other concrete examples.
