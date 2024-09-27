From: "ntkme" <ntkme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stub-ld does not throw `ENOENT` like missing ld.so
Date: Fri, 27 Sep 2024 21:21:16 +0000
Message-ID: <344080.c2380075026@nixpkgs.nixlore.dev>
In-Reply-To: <344080@nixpkgs.nixlore.dev>
References: <344080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344080#issuecomment-2380075026
X-GitHub-Login: ntkme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If my understanding it correct, there should be no way to fix this while retaining stub-ld functionality, short of patching the kernel.

Yes. I'm ok to close it as won't fix, as I managed to come up with a workaround: https://github.com/sass-contrib/sass-embedded-host-ruby/pull/235/files
