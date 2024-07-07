From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: system configuration with xserver (after system's python version bump to 3.12?)
Date: Sun, 07 Jul 2024 05:33:34 +0000
Message-ID: <325070.c2212329451@nixpkgs.nixlore.dev>
In-Reply-To: <325070@nixpkgs.nixlore.dev>
References: <325070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325070#issuecomment-2212329451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side suggestion: if you're using NixOS, you might prefer `nixos-unstable` branch instead of master.  Some of the issues you mentioned are blockers for moving that branch/channel.  Also you'll hit less cases of having to build packages yourself.
