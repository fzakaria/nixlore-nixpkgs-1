From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darling: drop
Date: Mon, 23 Jun 2025 13:31:26 +0000
Message-ID: <405727.c2996518045@nixpkgs.nixlore.dev>
In-Reply-To: <405727@nixpkgs.nixlore.dev>
References: <405727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405727#issuecomment-2996518045
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> remove all sources of Python2 in nixpkgs

I really hope that it means CPython2, as PyPy2 is maintained and will stay maintained longer than all Python3 dialects existing today.

> only x86_64-darwin binaries can be emulated

We do have emulators of historical software, no? 

A priori vulnerabilities in CPython2 might not be that different from issues in the emulated abandonware.

But  I agree that a vendored large and fragile thing needs a maintainer planning to keep using it (which has to be someone different, given that the previous maintainer is fine with removal)
