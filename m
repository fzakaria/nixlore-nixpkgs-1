From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: reiser4progs and partitionmanager after staging-next 2024-12-04 #361878
Date: Tue, 24 Dec 2024 04:39:43 +0000
Message-ID: <367696.c2560637199@nixpkgs.nixlore.dev>
In-Reply-To: <367696@nixpkgs.nixlore.dev>
References: <367696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367696#issuecomment-2560637199
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, ReiserFS is deprecated for quite some time and [is removed](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=c01f664e4ca210823b7594b50669bbd9b0a3c3b0) in the next Linux 6.13 release. The last release of reiser4progs is also 3 years ago.

Could we consider removing all relevant packages and disable these features from downstream programs? I'm not sure how many ReiserFS users are there though...
