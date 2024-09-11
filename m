From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Wed, 11 Sep 2024 12:18:06 +0000
Message-ID: <322400.c2343511923@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2343511923
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, @ereslibre I see that nvidia-container-toolkit and libnvidia-container are outdated (the last one is two years old already).

I'm not super interested in bumping `libnvidia-container` myself. It's used by the `nvidia-container-runtime`, but I prefer the CDI approach myself.

That said, feel free to bump `libnvidia-container` and `nvidia-container-toolkit`, I don't see any PR's open bumping them.
