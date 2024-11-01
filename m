From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: restore ability to build with Open Watcom (off by default)
Date: Fri, 01 Nov 2024 22:13:23 +0000
Message-ID: <352914.c2452659552@nixpkgs.nixlore.dev>
In-Reply-To: <352914@nixpkgs.nixlore.dev>
References: <352914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352914#issuecomment-2452659552
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, why not. I’m curious, do you actually patch these BIOS files?

We had to do this in the past, yes. It's also interesting for people who want to build everything from source, because the "alternative BIOS sources" are pre-compiled C code which feels a bit like shipping binaries. :)
