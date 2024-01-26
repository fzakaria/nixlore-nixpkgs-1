From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use new tmpfiles API
Date: Fri, 26 Jan 2024 00:13:00 +0000
Message-ID: <280373.c1911203056@nixpkgs.nixlore.dev>
In-Reply-To: <280373@nixpkgs.nixlore.dev>
References: <280373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280373#issuecomment-1911203056
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 10- prefix looks fine to me. Not that it matters a lot but seems like a good default.
Entries are sorted alphabetically so parent directories are listed in there before their children. That was fine in our tests and we haven't encountered any issue yet.

I'm a bit unsure if we handle spaces in directories correctly though. I have to test that later today.

EDIT:
alright, everything seems to be quoted correctly. maybe we could break the quoting by having directories with a `'` but that seems like a weird usecase anyway :)
