From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: switch to latest ffmpeg
Date: Wed, 20 Nov 2024 15:45:50 +0000
Message-ID: <357575.c2488936289@nixpkgs.nixlore.dev>
In-Reply-To: <357575@nixpkgs.nixlore.dev>
References: <357575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357575#issuecomment-2488936289
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are trying to move away from these old FFmpeg versions entirely. Arch, for instance, ships FFmpeg 4 for compatibility with a few (mostly binary) packages, and FFmpeg 7, but no FFmpeg 6. Old versions should only be pinned where there is a compatibility issue and it is not possible to get a patch from upstream or another distro; please see the advice in `pkgs/development/libraries/ffmpeg/default.nix`. If it builds with just unversioned `ffmpeg`, that’s what it should use.

See also the prior work:

* https://github.com/NixOS/nixpkgs/pull/326618
* https://github.com/NixOS/nixpkgs/pull/336401
