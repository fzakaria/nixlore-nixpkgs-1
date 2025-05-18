From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Run OCR tasks in parallel
Date: Sun, 18 May 2025 11:35:24 +0000
Message-ID: <406517.c2888937486@nixpkgs.nixlore.dev>
In-Reply-To: <406517@nixpkgs.nixlore.dev>
References: <406517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406517#issuecomment-2888937486
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tfc would you mind either pushing that onto the branch yourself or doing that in a follow-up PR? I was really only trying to make OCR reliable again for my failing VM tests, and this seemed like an easy workaround for the long sequential runtimes. I've now resolved my issues via other PRs, so my interest in pushing this further is quite low.
> 
> I also don't want to stare at Python stuff to figure out how to (in general / best) rip the OCR stuff out into a separate module. This is not a language that I particularly enjoy working in…

I do really understand the motivation fades after solving your immediate problem, but this integration test driver is used widely, so maintainability is key for everyone. Complexity grows in small steps (like this one), and it's our job to contain it. Please provide the modularization step; I'll happily maintain it fully after merging, regardless of your future involvement.
