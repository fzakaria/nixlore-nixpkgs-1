From: "ebardie" <ebardie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq, search index error
Date: Wed, 26 Feb 2025 16:57:20 +0000
Message-ID: <264885.c2685650664@nixpkgs.nixlore.dev>
In-Reply-To: <264885@nixpkgs.nixlore.dev>
References: <264885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264885#issuecomment-2685650664
X-GitHub-Login: ebardie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which lead to me skirting the workaround I had in place for the when LoqSeq wasn't working with  the then current version of electron in NixOS.  It's now working fine with electron 34 (or at least doesn't trigger that error immediately, which it was doing with 100% reproducibility).  Doh!

NixOS's logseq package is still pinned to electron 27, which is EOL, so I still need to work around that, which I do by pointing the electron 34 binary at my logseq.app dir in a script rather than working out a NixOS overlay.
