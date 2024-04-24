From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `google-chrome` rendering broken on wayland, version M124 (124.0.6367.60)
Date: Wed, 24 Apr 2024 16:28:52 +0000
Message-ID: <306010.c2075372765@nixpkgs.nixlore.dev>
In-Reply-To: <306010@nixpkgs.nixlore.dev>
References: <306010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306010#issuecomment-2075372765
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/306471#issuecomment-2075022049 might be worth a read for those of you that may consider stepping up to maintain `google-chrome` :)

I would be heavily in favor of making `google-chrome` independent of `chromium`.

We (@networkException and I, the current and only `chromium` maintainers) are already at capacity with `chromium` (and `ungoogled-chromium`) maintenance.
We have by no means time to maintain `google-chrome` as well.

FYI: `google-chrome` is a binary package, unlike `chromium`, which is built from source.
Meaning `google-chrome` is extremely low maintenance, as can be seen from the commit log.

It just needs version bumps.
In theory, splitting the packages might also allow for quicker `google-chrome` bumps, since `chromium` may take a bit longer from time to time to fix some issues with our source build before it can be merged.
