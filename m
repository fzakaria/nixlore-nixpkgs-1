From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Wed, 31 Jul 2024 11:50:14 +0000
Message-ID: <328980.rc1698377506@nixpkgs.nixlore.dev>
In-Reply-To: <328980.patch.3482c1135c52@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.patch.3482c1135c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1698377506
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

Is there much value to keeping a binary-only package in Nixpkgs rather than out-of-tree, is it a common dependency?

> it wants to download and install the libtorch and liblantern libraries which doesn't work

Our `python3Packages.torch` can be/is consumed in C++/cmake projects, even though we haven't split libtorch out yet. Is there a way to undenvor libtorch in rPackages.torch? I'm not familiar with liblantern though
