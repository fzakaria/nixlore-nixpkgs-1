From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nixos/doc:_Add_chapter_=E2=80=9Cnecessary_syste?= =?utf-8?q?m_state=E2=80=9D?=
Date: Tue, 12 Dec 2023 14:07:15 +0000
Message-ID: <273384.c1852106388@nixpkgs.nixlore.dev>
In-Reply-To: <273384@nixpkgs.nixlore.dev>
References: <273384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273384#issuecomment-1852106388
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could document this by making each module declare its state locations, and then gather that up. Added benefit is that you can use it with an actual configuration, or even derive more configuration from it.

Thanks for the suggestion, that sounds quite interesting, though maybe as something to look towards in the future:
- updating all NixOS modules will be a lot of work;
- we'd need to figure out some testing strategy;
- as-is, it doesn't quite solve the same problem: producing a machine-readable state of paths that are expected to persist, vs. a human-readable explanation of what persistent paths NixOS needs *and why*.

To be clear, I do not intend the “Necessary state” chapter to be an exhaustive reference of all possible state introduced by all possible modules, merely that of a “normal” NixOS installation, since that often seems to trip people up.
