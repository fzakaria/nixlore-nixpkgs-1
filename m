From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] exim: 4.96.2 -> 4.97.1
Date: Mon, 15 Jan 2024 22:20:02 +0000
Message-ID: <279340.r1822304982@nixpkgs.nixlore.dev>
In-Reply-To: <279340@nixpkgs.nixlore.dev>
References: <279340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279340#pullrequestreview-1822304982
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I made some functional tests, it looks fine.

No announced breaking change and the "notable change" in `exim` 4.17.0 only affect logs.

The most notable change for `opendmarc` is possibly the security fix for CVE-2019-20790...

This feels safe enough to be backported, I'm going to merge.

Result of `nixpkgs-review pr 279340` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- exim
- opendmarc
- opendmarc.bin
- opendmarc.dev
- opendmarc.doc
- perl536Packages.FileFcntlLock
- perl536Packages.FileFcntlLock.devdoc
- perl538Packages.FileFcntlLock
- perl538Packages.FileFcntlLock.devdoc

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
