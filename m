From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.bash
Date: Mon, 09 Mar 2026 17:44:32 +0000
Message-ID: <333338.c4025621981@nixpkgs.nixlore.dev>
In-Reply-To: <333338@nixpkgs.nixlore.dev>
References: <333338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333338#issuecomment-4025621981
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the all of patches gave mea garbage was found in patch input error: 
```sh
applying patch /nix/store/k0mbfywlfgzpf42f4j7n0p679x5vawyz-0007-fix-static-build.patch
patch: **** Only garbage was found in the patch input.
```

so it's not clear that this is the solution @theoparis.
