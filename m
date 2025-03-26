From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.sh (test timeout)
Date: Wed, 26 Mar 2025 05:01:17 +0000
Message-ID: <360987.c2753249012@nixpkgs.nixlore.dev>
In-Reply-To: <360987@nixpkgs.nixlore.dev>
References: <360987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360987#issuecomment-2753249012
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this today while updating. I had successful builds on [2.0.7 but not 2.2.1](https://github.com/NixOS/nixpkgs/commit/00288715b41505000a2fdc261ecf69949853896f). In the upstream test code there is a link to this issue that is marked resolved quite a while ago https://github.com/amoffat/sh/issues/564. And it seems weird that this nix issue is so old compared to it cropping up on my system just now.
