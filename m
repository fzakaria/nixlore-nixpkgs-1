From: "dhkolf" <dhkolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Mon, 10 Nov 2025 19:51:34 +0000
Message-ID: <345965.c3513655554@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-3513655554
X-GitHub-Login: dhkolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that I got the hash from the original report (`CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=`) when I `gunzip` the dkjson-2.8.tar.gz file and take the hash from the uncompressed tar-archive. In case the unzipping is always applied, it should still be reproducible.
