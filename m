From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.torch: Fix torch
Date: Mon, 11 Dec 2023 23:49:44 +0000
Message-ID: <273536.c1851077874@nixpkgs.nixlore.dev>
In-Reply-To: <273536@nixpkgs.nixlore.dev>
References: <273536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-1851077874
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I picked the wrong time to put this PR up for review.

When I tested this PR rebased onto master, it doesn't run, because `torch` checks for CUDA 11.7.0, and master now packages 11.7.1.

Looks like CUDA is getting a major overhaul in nixpkgs right now as well. https://discourse.nixos.org/t/cuda-team-roadmap-and-call-for-sponsors/29495. 

Building from source may be easier once CUDA has been reworked.
