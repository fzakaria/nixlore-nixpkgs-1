From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc/doc-support: Generalize library docs code
Date: Mon, 29 Jul 2024 10:52:51 +0000
Message-ID: <305847.c2255611512@nixpkgs.nixlore.dev>
In-Reply-To: <305847@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847#issuecomment-2255611512
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it has been "generalized" with default arguments.
I don't like that, because it confuses the specifics and the tooling, but either way this patch is useless now and needs to be re-done.

That's fine. It was just a small refactor anyway.
I'd still recommend to factor out a generic function without any of `lib` specifics, but it's probably most effective that you do it, considering your focus on docs.
