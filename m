From: "R1kaB3rN" <R1kaB3rN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher-unwrapped: 1.2.6 -> 1.2.7
Date: Mon, 07 Jul 2025 21:43:28 +0000
Message-ID: <422875.c3046600425@nixpkgs.nixlore.dev>
In-Reply-To: <422875@nixpkgs.nixlore.dev>
References: <422875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422875#issuecomment-3046600425
X-GitHub-Login: R1kaB3rN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One thing I will mention is that they downgraded pyzstd upstream: [Open-Wine-Components/umu-launcher#462](https://github.com/Open-Wine-Components/umu-launcher/pull/462). There isn't much of an explanation, but I think they did so due to a test fail, which succeeds with the newer pyzstd version in nixpkgs, so I'm not sure what's going on.
> 
> Good spot!
> 
> Any insight @R1kaB3rN ?
> 
> I'd suggest as the test is passing for us, we merge optimistically, being ready to investigate or revert if issues are reported.

Yeah, it was only downgraded for those who use our .deb packages (e.g. Ubuntu) due to an ImportError. 

Otherwise, it’s fine to use the latest pyzstd here.
