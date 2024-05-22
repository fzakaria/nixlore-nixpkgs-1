From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules 7.0.12-6.9
Date: Wed, 22 May 2024 21:07:48 +0000
Message-ID: <312336.c2125748070@nixpkgs.nixlore.dev>
In-Reply-To: <312336@nixpkgs.nixlore.dev>
References: <312336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312336#issuecomment-2125748070
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the [VirtualBox Changelog](https://www.virtualbox.org/wiki/Changelog), version 7.0.16 adds support for kernel 6.9(see the [upstream bug report](https://www.virtualbox.org/ticket/22033)). Therefore, #311362 should resolve this, but it depends on #303790 being merged first. Once both of those are merged, the build should be fixed. For now, though, you should set `virtualisation.virtualbox.host.enable` to `false`.
