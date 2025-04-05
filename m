From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voms: 2.1.0 -> 2.1.2
Date: Sat, 05 Apr 2025 19:56:15 +0000
Message-ID: <393894.c2781063001@nixpkgs.nixlore.dev>
In-Reply-To: <393894@nixpkgs.nixlore.dev>
References: <393894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393894#issuecomment-2781063001
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's currently some issues with my CERN account. I need a week or two before I'm able to test it.

As it's just a patch release, I think it's safe to merge as long as `xrootd`, `xrootd.tests` and `root` build.

@ofborg build xrootd xrootd.tests
@ofborg build root
