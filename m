From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium/ungoogled-chromium: audio broken on 135.0.7049.52
Date: Wed, 09 Apr 2025 19:10:02 +0000
Message-ID: <397261.c2790745451@nixpkgs.nixlore.dev>
In-Reply-To: <397261@nixpkgs.nixlore.dev>
References: <397261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397261#issuecomment-2790745451
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all, could you post the output of `nix-info --markdown`

I provided the exact nixpkgs revision, that should suffice. `nix-info` won't provide you other useful info about the system.
Though you're right, I neglected to mention that I use NixOS.

> you are on a version of nixpkgs which isn't even in nixpkgs-unstable or stable yet

That's untrue, the tracker is probably just broken. I know for a fact that I use `nixos-unstable`. You might consider using a working tracker like https://nixpkgs-tracker.ocfox.me/?pr=396199, which correctly shows that it has reached `nixos-unstable`.
I know how git branches work, I've submitted ~200 PRs here and used to be a committer.

Also, `nixos-unstable` is even more recent right now - at the time of writing it's now at c8cd81426f45942bb2906d5ed2fe21d2f19d95b7 which you can verify by opening https://github.com/NixOS/nixpkgs/tree/nixos-unstable.

> This might be an upstream issue

It might be, but why would `google-chrome` work and `chromium` doesn't?
To me that indicates something with the nixpkgs build, since chromium is ostensibly from-source and chrome isn't.
