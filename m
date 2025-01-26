From: "olaffreund" <olaffreund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.libcxx: fix build by disabling test
Date: Sun, 26 Jan 2025 01:08:44 +0000
Message-ID: <375850.c2614159423@nixpkgs.nixlore.dev>
In-Reply-To: <375850@nixpkgs.nixlore.dev>
References: <375850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375850#issuecomment-2614159423
X-GitHub-Login: olaffreund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Will this be merged into the stable as well ?
> 
> I think what you might be waiting for is just for this to land in `nixpkgs-unstable`, where it has not quite landed yet as of now, because it takes some time for channels to advance. A few days at most, unless something is seriously 'blocking' the channel. You can keep track whether a PR has landed in a channel yet here: https://nixpk.gs/pr-tracker.html?pr=375850
> 
> What people usually do to get away from breakage like this is stay on the last working version until the fix is ready, or move forward to a newer commit on master, which has not landed yet. Though I have no idea how that stuff works without flakes, besides picking the previous generation in the bootloader.
> 
> It does not look like the change to the wrapper that caused this build failure was backported into a release, and the package seems to be building fine on `24.11`: https://hydra.nixos.org/build/284989140

Looks like if I use 24.11 and do not mix stable and unstable packages I'm all good. I was running ollama from unstable with rocm packages from unstable as well. Thanks for the update I will just need to wait then. Cheers
