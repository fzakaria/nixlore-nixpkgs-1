From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 25 Jan 2025 17:57:15 +0000
Message-ID: <303849.c2614047783@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2614047783
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this over the addition of `pkgsLLVMLibc` in #363449. Some infinite recursions for some of the tests, but only for `pkgsLLVMLibc`. I assume they will be fixed once #375330 is done. @RossComputerGuy

Not a blocker for this, though, the tests are commented out in the meantime (and are only run manually anyway).

Will merge later today.
