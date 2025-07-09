From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/network-interfaces: wakeOnLan: error: cannot coerce a list to a string: [ "magic" ]
Date: Wed, 09 Jul 2025 08:38:03 +0000
Message-ID: <423402.c3051705223@nixpkgs.nixlore.dev>
In-Reply-To: <423402@nixpkgs.nixlore.dev>
References: <423402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423402#issuecomment-3051705223
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my config I had added a `systemd.network.links."40-lan".linkConfig.WakeOnLan = "magic"` setting to match `networking.interfaces.lan.wakeOnLan.enable = true`.

It's good that I can now remove duplicated config, thanks @mweinelt.

However, I am astounded that the error from PR #420912 slipped past testing.
