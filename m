From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to create a docker image with runAsRoot
Date: Thu, 25 Jul 2024 05:57:22 +0000
Message-ID: <325308.c2249520440@nixpkgs.nixlore.dev>
In-Reply-To: <325308@nixpkgs.nixlore.dev>
References: <325308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325308#issuecomment-2249520440
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see some workarounds there

Note that those workarounds need to be applied to the VM that dockerTools creates and runs, not the host machine running `nix-build`.

> and then switch to the new option once this is merged

It would help if you could test that the patch fixes the problem you were seeing in the first place, and make a note on the pull request to that effect.
