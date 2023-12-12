From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nixos/doc:_Add_chapter_=E2=80=9Cnecessary_syste?= =?utf-8?q?m_state=E2=80=9D?=
Date: Tue, 12 Dec 2023 16:13:00 +0000
Message-ID: <273384.c1852352809@nixpkgs.nixlore.dev>
In-Reply-To: <273384@nixpkgs.nixlore.dev>
References: <273384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273384#issuecomment-1852352809
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Thanks for the suggestion, that sounds quite interesting, though maybe as something to look towards in the future:

Indeed this is not an objection to these docs.

> * updating all NixOS modules will be a lot of work;

It's a collaborative project. This could grow over time.

> * we'd need to figure out some testing strategy;

We could use something like Impermanence in the tests, and add a test case that reboots and then check that e.g. the service starts and held some data.

> * as-is, it doesn't quite solve the same problem: producing a machine-readable state of paths that are expected to persist, vs. a human-readable explanation of what persistent paths NixOS needs _and why_.

That could be added to the new `state.<name>.*` options.

> To be clear, I do not intend the “Necessary state” chapter to be an exhaustive reference of all possible state introduced by all possible modules, merely that of a “normal” NixOS installation, since that often seems to trip people up.

Perhaps, if implemented, this could be generated from an empty NixOS config, with a few paragraphs of introduction.
