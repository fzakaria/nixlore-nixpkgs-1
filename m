From: "DOD-101" <DOD-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backlight-control-rs: init at 1.0.0
Date: Mon, 09 Dec 2024 10:32:41 +0000
Message-ID: <360810.c2527534406@nixpkgs.nixlore.dev>
In-Reply-To: <360810@nixpkgs.nixlore.dev>
References: <360810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360810#issuecomment-2527534406
X-GitHub-Login: DOD-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not objections, but `systemd-logind` already provides a backlight control api via DBus, and [brightnessctl](https://search.nixos.org/packages?channel=unstable&show=brightnessctl&from=0&size=50&sort=relevance&type=packages&query=brightnessctl) consumes it, and in this way a udev file or setuid is not needed. Such program might be useful on "suckless" systems, but since NixOS bundles systemd, it is not particularly useful on NixOS.

Closing this PR for now in favor of brightnessctl as an alternative.
