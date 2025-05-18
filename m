From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Run OCR tasks in parallel
Date: Sun, 18 May 2025 09:16:22 +0000
Message-ID: <406517.c2888877623@nixpkgs.nixlore.dev>
In-Reply-To: <406517@nixpkgs.nixlore.dev>
References: <406517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406517#issuecomment-2888877623
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc would you mind either pushing that onto the branch yourself or doing that in a follow-up PR? I was really only trying to make OCR reliable again for my failing VM tests, and this seemed like an easy workaround for the long sequential runtimes. I've now resolved my issues via other PRs, so my interest in pushing this further is quite low.

I also don't want to stare at Python stuff to figure out how to (in general / best) rip the OCR stuff out into a separate module. This is not a language that I particularly enjoy working in…
