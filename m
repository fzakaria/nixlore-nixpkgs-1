From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/boot.initrd.systemd: /sysroot/run bind mount destroys systemd credentials
Date: Tue, 01 Jul 2025 17:59:14 +0000
Message-ID: <421388.c3025016445@nixpkgs.nixlore.dev>
In-Reply-To: <421388@nixpkgs.nixlore.dev>
References: <421388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421388#issuecomment-3025016445
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this doesn't exist in 25.05 yet. I tried to backport the PR to 25.05, but the test still seems to fail. Checking...
