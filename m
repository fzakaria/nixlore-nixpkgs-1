From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix missing atomic ops errors on risc-v
Date: Fri, 17 Nov 2023 10:16:16 +0000
Message-ID: <268067.c1816095478@nixpkgs.nixlore.dev>
In-Reply-To: <268067@nixpkgs.nixlore.dev>
References: <268067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268067#issuecomment-1816095478
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not excited about carrying a gcc patch simply in order to eliminate LDFLAGS from a few packages.

I suspect that there are way more broken packages that we don't know about, since nobody builds the whole nixpkgs on risc-v.

For now I just discovered cmake and llvm 17, so I can certainly apply the workaround to those too.

Up to you.
