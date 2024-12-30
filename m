From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hatch
Date: Mon, 30 Dec 2024 19:57:15 +0000
Message-ID: <366359.c2565865405@nixpkgs.nixlore.dev>
In-Reply-To: <366359@nixpkgs.nixlore.dev>
References: <366359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366359#issuecomment-2565865405
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no darwin machine at hand so unfortunately I cannot help with this :(

The newer build failures, after the staging merge, are on NixOS.
Personally, on an x86_64-linux system.

~~(Currently building from latest staging to see if the issue persists)~~
As of `92be6e3838724fa1503e701dffd7fa3704526304` `python3.12-fs-2.4.16` is still failing for me, which is a dependency of hatch.
So, again, not sure if hatch itself is working fine at this point.
