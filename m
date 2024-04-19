From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Fri, 19 Apr 2024 16:02:15 +0000
Message-ID: <305146.c2066868219@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2066868219
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that's the only concern, the option I described would also be sufficient; keep the old versions in separate files as they are right now and only attempt to commonise the latest versions.

The commonification of LLVM is already done and I don't want to split things up into a legacy set of things because of redundancy.

> The reason I'm slightly in favour is just that IME having old versions around can be really valuable at times, so I generally like keeping stuff for as long as it doesn't cause an actual maintenance burden.

Yeah, though people can import older versions of Nixpkgs if they really want an ancient version of a package. Anything critical to Nixpkgs, we can do extra stuff for if they really need to be on an old version of LLVM.

> GCC in nixpkgs supports all the way back to 4.8.

As GCC is needed for literally everything in Nixpkgs, I think that GCC having versions that old makes sense. However, LLVM does not have as many dependent packages.
