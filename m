From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Sun, 21 Jan 2024 15:19:44 +0000
Message-ID: <282383.c1902668735@nixpkgs.nixlore.dev>
In-Reply-To: <282383@nixpkgs.nixlore.dev>
References: <282383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282383#issuecomment-1902668735
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On nixpkgs master (post-#281579, see https://nixpk.gs/pr-tracker.html?pr=281579 for information about channel updates), Sage builds successfully, but Sage tests fail due to a harmless DeprecationWarning coming from a Cython import (`DeprecationWarning: dep_util is Deprecated. Use functions from setuptools instead.`). Therefore, at least for the time being, it is safe to use `sage.override { requireSageTests = false; }` as a workaround.
> 

I see. Looking forward to the sage 10.2 upgrade!
