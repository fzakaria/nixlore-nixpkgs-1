From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 06:58:33 +0000
Message-ID: <396168.r2745055595@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#pullrequestreview-2745055595
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @arianvp mentioned, SELinux support in Nix is broken, and unlikely to be fixed any time soon, if ever (https://github.com/NixOS/rfcs/pull/41, https://github.com/NixOS/nix/pull/2670).

Given this, I'm not sure I see the value in this config option, even on non-NixOS. At a minimum, I guess packages can then introspect runtime SEPolicy stuff? But I doubt many do that.
