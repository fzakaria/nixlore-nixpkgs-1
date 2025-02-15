From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcode-intel: enable building on platforms other than x86_64-linux
Date: Sat, 15 Feb 2025 16:51:44 +0000
Message-ID: <380722.c2661001607@nixpkgs.nixlore.dev>
In-Reply-To: <380722@nixpkgs.nixlore.dev>
References: <380722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380722#issuecomment-2661001607
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why not adding other platforms to iucode_tool?
> 
> iucode-tool uses stuff from cpuid.h at runtime, which is only available for x86-compatible platforms AFAIK.

Hm, yeah.. It seems so. I've just installed it and tried it out. Sigh.

What's your usecase? What's the advantage here?
