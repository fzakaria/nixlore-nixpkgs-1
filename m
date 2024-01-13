From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: 5.0-19870 -> 5.0-20347
Date: Sat, 13 Jan 2024 16:38:36 +0000
Message-ID: <279439.c1890587909@nixpkgs.nixlore.dev>
In-Reply-To: <279439@nixpkgs.nixlore.dev>
References: <279439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279439#issuecomment-1890587909
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > When testing with this locally, I noticed that the `find-minizip-ng.patch` seems to also be no longer required. At least I got everything to build and run without it.
> 
> I didn't check it yet, but I believe that without this patch Dolphin uses a vendored version of zlib-ng unless something did change in this release.

Ah okay thanks. Is there an easy way we could test to see what winds up vendored and what winds up not?
