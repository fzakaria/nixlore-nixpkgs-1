From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fragment-mono: init at 1.21
Date: Mon, 02 Sep 2024 03:15:44 +0000
Message-ID: <337557.c2323731957@nixpkgs.nixlore.dev>
In-Reply-To: <337557@nixpkgs.nixlore.dev>
References: <337557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337557#issuecomment-2323731957
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see, could be clearer to write that explicitly in CONTRIBUTING.md, as I assumed `oh, forgot to insert whitespace` only meant formatting changes.

The idea behind this is more general, and a bit hard to express in words.
The idea is that small fixups - including but not limited to formatting - do not need an entry in the commit history.

Further, there is another unwritten rule: the first time a package is included in Nixpkgs, it should be included as if it was done perfectly. 
Therefore, even big fixups like "add changelog link" or "add Python as dependency (thanks EggSpam for noticing this!)" should not appear in the commit history of a new package.

(Obviously there are exceptions, such as including a package that requires a modification in another existing package - but this is another story...)
