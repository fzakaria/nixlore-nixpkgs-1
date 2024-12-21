From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php84: 8.4.1 -> 8.4.2
Date: Sat, 21 Dec 2024 15:39:05 +0000
Message-ID: <366736.c2558154347@nixpkgs.nixlore.dev>
In-Reply-To: <366736@nixpkgs.nixlore.dev>
References: <366736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366736#issuecomment-2558154347
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, the rule in place in Nixpkgs is to backport only for security reason

I think there's a misunderstanding, we have pretty much have a "don't break stuff" rule, so to me it's up to the subsystem's maintainers: https://github.com/NixOS/nixpkgs/blob/44f293ffad589be9063688b81bbc009332ef3679/CONTRIBUTING.md?plain=1#L471-L481

My stance is that patch-level releases are usually safe to backport. I mostly check the release notes to make sure there's nothing iffy in those though.

The security argument is relevant if the fix is breaking in some way.
