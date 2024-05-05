From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix switching from dbus-broker to dbus
Date: Sun, 05 May 2024 16:01:23 +0000
Message-ID: <309068.c2094860864@nixpkgs.nixlore.dev>
In-Reply-To: <309068@nixpkgs.nixlore.dev>
References: <309068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309068#issuecomment-2094860864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 please add the NixOS VM test that's been circulating to this PR.

The one that K900 posted yesterday is failing because only the special case for dbus is fixed, not the general issue with aliases.

It could probably be adopted and changed to test dbus specifically though.
