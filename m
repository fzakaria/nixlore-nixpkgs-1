From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 22:37:01 +0000
Message-ID: <385366.c2686365766@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686365766
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tried it on a Mac VM and it seems like I also have that env var auto-set. It's probably done by either the nix-daemon or the .zshrc file or whatever sets up the nix profile.

However, I was not able to pass in any of the allowed env-vars to the builder process. Don't know why. Maybe I just don't know how this works.

Also tried setting the env-var on NixOS, but nix-build didn't inherit it....
