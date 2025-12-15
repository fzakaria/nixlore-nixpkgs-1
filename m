From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] glibc: 2.40-66 -> 2.42-47
Date: Mon, 15 Dec 2025 16:51:08 +0000
Message-ID: <379542.c3656655788@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542#issuecomment-3656655788
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please consider holding off this on this for a short while, at least for a short while until https://gitlab.com/qemu-project/qemu/-/issues/3065 ("Missing support for termios2 required on some architectures after glibc 2.42 upgrade") can be sorted. Otherwise it affects qemu-user use cases like non-native-arch containers and possibly non-native nix builds pretty annoyingly.

I'm going to try to handle this maybe this weekend or next week. I have a patchset almost ready, and I'll send a fix to qemu for staging-nixos if a new patch version hasn't been released by then.

Edit: ~~Tentatively:~~ Please follow:

- #471270
