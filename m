From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] browsr: 1.19.0 -> 1.21.0, mupdf: 1.23.6 -> 1.24.8, python312Packages.pymupdf: 1.23.6 -> 1.24.8, python312Packages.textual-universal-directory: 1.1.0 -> 1.5.0
Date: Thu, 15 Aug 2024 14:51:57 +0000
Message-ID: <332385.c2291441900@nixpkgs.nixlore.dev>
In-Reply-To: <332385@nixpkgs.nixlore.dev>
References: <332385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332385#issuecomment-2291441900
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the change is so trivial IMO creating another PR is just creating overhead for reviewers and mergers.

It also makes it an absolute PITB for someone who just wants to contribute a fix and isn't wanting to be nitpicked to death by drift in reviewer's preferences and optional fields since the package was first merged in. In this case, adding a mainProgram option would be trivial, but would require bouncing back through a git rebase that not every contributor would be comfortable with. The other two PRs linked make major changes to the mupdf package. If those changes are desired, they should be subject to a completely different process than just a quick build fix submission by someone who is not the package maintainer and who just needs the package to build in order to fix their own problem. I just wanted browsr to work, I didn't want to adopt mupdf. I just needed to fix mupdf in order to get there.
