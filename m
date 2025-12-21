From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Sun, 21 Dec 2025 19:07:31 +0000
Message-ID: <292049.c3679303052@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-3679303052
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this can be closed due to https://github.com/NixOS/nixpkgs/pull/466511 and the preceding MR it mentions. See https://search.nixos.org/options?query=ddccontrol.

Worth noting that on my machine [`hardware.i2c.enable`’s `uaccess` rule doesn’t seem to work](https://discourse.nixos.org/t/udev-regression-recommended-way-for-udev-rules/73061/9), but the ddccontrol module mentions setting up the i2c group, so that’s a separate issue.
