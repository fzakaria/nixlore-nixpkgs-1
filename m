From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Fri, 11 Oct 2024 06:36:37 +0000
Message-ID: <347724.c2406649554@nixpkgs.nixlore.dev>
In-Reply-To: <347724@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#issuecomment-2406649554
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD" makes my PC shut itself down
>
> you might want to add `--build-args "--cores <n> --max-jobs <m>"` where n*m is less than your number of cpu core minus a margin of your choosing to the nixpkgs-review command.

Thanks!

> That being said, usually when one forgets that, the worst that can happen is that the memory and the swap are completely full, which will freeze your PC for some minutes before the linux oom killer decides to kill some stuff, but it should not shut down. If your pc shuts down, that is a bit worrisome. You should monitor temperature... Anyway, that's outside the scope of this PR.

I exaggerated for comedic effect: it just stays frozen forever and I need to manually shut it down.
