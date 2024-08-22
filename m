From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flip the default value of `ignoreCompilationError` to `false` for Emacs package
Date: Thu, 22 Aug 2024 00:55:13 +0000
Message-ID: <335442.c2303365653@nixpkgs.nixlore.dev>
In-Reply-To: <335442@nixpkgs.nixlore.dev>
References: <335442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335442#issuecomment-2303365653
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like some data.
Supposing that our packaging job is working without bugs:

- What is the percentage of these machine-generated packages that will break if we force native compilation globally?
- How hard will be to fix them (whether by sending patches to their upstreams, crafting special options for them etc.)?
- What is expected to happen when we switch to a new version of Emacs?
  - I guess that newer versions of Emacs will become progressively stricter, therefore some packages will switch to a state of "broken in the newer Emacs".
