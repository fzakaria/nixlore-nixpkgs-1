From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Wed, 10 Jul 2024 03:03:10 +0000
Message-ID: <320328.c2219452214@nixpkgs.nixlore.dev>
In-Reply-To: <320328@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#issuecomment-2219452214
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is an unfree, binary-only package, and some of observations I did before for vlc and pcsx2 do not apply.

However, I believe it is not really interesting to "merge" both codes in a same expressions, because they are different. There is few to no benefit on "factoring the common terms"  since the common term is too small.

Further, it falls on the previous problem: the Linux and MacOS binaries follow distinct paths, and the maintainers of one have no interest in maintain the other (in a legal sense, something like "I have the tools to test and approve a PR").

Yes, I have noticed the maintainers are the same in this case, but the general principle still applies.

Suppose that a a third person wants to contribute by sending a PR updating only the Apple package, since theey has no Linux to test it. It would be counterproductive to block such a PR.
