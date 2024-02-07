From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm-16.0.6
Date: Wed, 07 Feb 2024 00:03:54 +0000
Message-ID: <284056.c1930985305@nixpkgs.nixlore.dev>
In-Reply-To: <284056@nixpkgs.nixlore.dev>
References: <284056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284056#issuecomment-1930985305
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's plausible that Crowdstrike reads the test file and updates the atime in the middle of the test.  (Company-owned Mac, so I can't turn this off to test.).  

Does Hydra build for ARM Macs?  Searching for llvm, I only see `aarch64-linux` and `x86_64-darwin`.  I've been assuming that this is why I'm building these locally, when I would prefer to download them from Hydra, but I could easily be wrong.
