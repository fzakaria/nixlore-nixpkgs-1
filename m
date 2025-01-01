From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucc: CUDA fixups
Date: Wed, 01 Jan 2025 20:33:16 +0000
Message-ID: <369956.c2567137763@nixpkgs.nixlore.dev>
In-Reply-To: <369956@nixpkgs.nixlore.dev>
References: <369956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369956#issuecomment-2567137763
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! It builds again. Two comments:
> 
> 1. Using the `effectiveStdenv` solution needs to be re-implemented for every package that has CUDA support. I.e. ucc is only the first package in line to be fixed (?)

As of right now that’s correct — packages which compile CUDA code during their build should use the `effectiveStdenv` pattern.

> 2. This PR contains a lot of different changes, all in one commit. It would be easier to read if formatting and pure cleanups would be in separate commits.

Will do!
