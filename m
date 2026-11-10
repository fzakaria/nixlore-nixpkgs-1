From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.zig-mode: replace program
Date: Tue, 10 Nov 2026 22:08:16 +0000
Message-ID: <343470.c6780595642@nixpkgs.nixlore.dev>
In-Reply-To: <343470@nixpkgs.nixlore.dev>
References: <343470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343470#issuecomment-6780595642
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you have seen, it is a common practice in Nixpkgs to patch in absolute path instead of relying on PATH.  It makes simple use cases work out-of-the-box but makes not-so-simple use cases harder.

> are there guidelines about this?

I am not aware.  I think it is done case-by-case.

> There are instances of substituteInPlace for curl (elfeed), sqlite or even age and if anyone has them specifically setup in their environment (for example, patched to reproduce an issue or even just a simple wrapper script to set a few options) these packages now need to be worked around instead of working out of the box.

Sorry, I am not convinced.  For these 3 examples, I still think pros of patching outweigh the cons.  The cases you described are not common.
