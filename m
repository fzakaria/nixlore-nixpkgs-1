From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Fri, 26 Jul 2024 21:54:08 +0000
Message-ID: <328980.c2253558467@nixpkgs.nixlore.dev>
In-Reply-To: <328980@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#issuecomment-2253558467
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! 6 lines of code changed is much nicer than 70, and much more maintainable. 

I suggest making a wiki entry or very visible doc strings as part of this PR if possible, as using nixglhost is not obvious or necessary in all cases, and I don't feel comfortable wrapping every call to R with nixglhost silently.

The user might also want to know how to download the CPU version, if hard drive space is a concern.

I can't test on NixOS right now as my dev machine is in for service. @jbedo, are you able to test on NixOS?

There might be some interest in compiling `liblantern` and `libtorch` from source, but I think that is a separate PR. We would need help from the CUDA team, because @jbedo and I both had trouble getting them to compile.
