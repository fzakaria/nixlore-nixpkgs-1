From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] power-profiles-daemon: 0.20 -> 0.21
Date: Mon, 08 Apr 2024 07:41:57 +0000
Message-ID: <301466.c2042069701@nixpkgs.nixlore.dev>
In-Reply-To: <301466@nixpkgs.nixlore.dev>
References: <301466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301466#issuecomment-2042069701
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This release creates a dependency between upower and ppd. Power-profiles-daemon now query the upower dbus interface to figure out whether or not the device operates on battery mode to underclock the CPU when the balanced mode is enabled.

So should we add an assertion checking upower is also enabled to `nixos/modules/services/hardware/power-profiles-daemon.nix`? Or does it still work somewhat without it running?
