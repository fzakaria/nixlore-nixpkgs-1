From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amazon: drop
Date: Wed, 22 Nov 2023 18:26:00 +0000
Message-ID: <269240.c1823268513@nixpkgs.nixlore.dev>
In-Reply-To: <269240@nixpkgs.nixlore.dev>
References: <269240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269240#issuecomment-1823268513
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case that the brokenness is not "can't build with Nix" but something else, could you please explain what exactly is broken in the individual commits?

~~I just recently tried to fix the build of the ZFS image by fixing `zpool-auto-expand-partitions` in https://github.com/NixOS/nixpkgs/pull/268562 (which may or may not be contributing to the problem :shrug:) and was confused at what could be broken if I was able to fix the build failure.~~

~~The issue is that, at least in the ZFS image's case, QEMU appears to hang while building the image, as you can see by this log output:~~

If anybody wants to fix this up now or after the fact, it'd be nice to have the details of what's actually broken (especially since the initial interpretation of "broken" is "the Nix build fails", not "this doesn't work right", at least for me / in this repository) :)
