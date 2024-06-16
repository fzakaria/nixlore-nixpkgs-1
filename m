From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sun, 16 Jun 2024 04:51:13 +0000
Message-ID: <317959.c2171045257@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2171045257
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To keep the description succinct and concise and free from words that provide no additional meaning.

IMO The smooth and less ambiguous grammar should be the first guarantee. Deleting "A/An/THE" does not significantly reduce the time of reading or reduce the size of the repository.

> [OpenBSD's Porting Guide (see 18.)](https://www.openbsd.org/faq/ports/guide.html) shares similar recommendations as the the nixpkgs' pkgs/README.md and recommends to "remove the article altogether:"

Okay, that's at least the same rule from somewhere. I just checked and it seems that Debian does not add the A/An/The prefix, while Arch and Fedora do not restrict this. Of course I'm not saying that OpenBSD is the "model distribution", or that Fedora and Arch are. But attitudes on this issue are clearly divided.

I think this needs further discussion. This may have something to do with native language habits. Some other people in the Chinese group also complained to me that removing the prefix Definite/Indefinite article makes no sense. However, I don't know why, given a controversial decision, this PR was merged within a few days without any discussion about it. This is obviously inappropriate.

> Which examples did you find?

I mean editing the doc in one commit with the treewide change.

> Unfortunately I do not have a good answer for that from the top of my head. Let me give it some thought.

If you just give a command (thanks for giving the command at least), we can directly reproduce the diff. If you throw some other modifications into it (I mean the documentation, other parts haven't been fully checked yet), things get a little more difficult.
