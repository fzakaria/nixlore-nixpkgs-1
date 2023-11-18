From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mercury-browser-bin: init at 122.0.2
Date: Sat, 18 Nov 2023 20:13:50 +0000
Message-ID: <261805.c1817625010@nixpkgs.nixlore.dev>
In-Reply-To: <261805@nixpkgs.nixlore.dev>
References: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805#issuecomment-1817625010
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to build the package, i ran into this:
```
error: builder for '/nix/store/xhsz15vikvlzd6y3jy33x6s5rara2kjb-aria2-1.37.0.drv' failed with exit code 1;
       last 10 log lines:
       > patching file src/MetalinkEntry.cc
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file src/MetalinkEntry.cc.rej
       > patching file src/a2functional.h
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file src/a2functional.h.rej
       For full logs, run 'nix log /nix/store/xhsz15vikvlzd6y3jy33x6s5rara2kjb-aria2-1.37.0.drv'.
error: 1 dependencies of derivation '/nix/store/gf7a825ak7qg8hsvyrwmm162h7pvchqb-uget-2.2.3-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d7qg01im55ypy1r0b68wv6rrwbhn0lxm-uget-integrator-1.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/svzlfhyjssbpz4sz8grjcqhy415j09y8-mercury-browser-115.4.0.drv' failed to build
```

did i use it wrong somehow? 😅

edit: current version works!
