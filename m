From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox-guest-modules-mainline: init
Date: Wed, 02 Jul 2025 15:28:39 +0000
Message-ID: <421602.c3028307291@nixpkgs.nixlore.dev>
In-Reply-To: <421602@nixpkgs.nixlore.dev>
References: <421602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421602#issuecomment-3028307291
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fedora [enabled the upstream version](https://src.fedoraproject.org/rpms/kernel/c/5d7cf4582847852950c9650e68943241cf68468a) this year in their default kernel. Arch enabled it [six years ago](https://gitlab.archlinux.org/archlinux/packaging/packages/linux/-/commit/4ce5aa26d45f2ec30ffb926f3450ae225226dc41). I think we can just follow suit. If we want to allow overriding upstream modules then I think the `buildEnv` parameters in `pkgs/os-specific/linux/kmod/aggregator.nix` could be adjusted for that.
