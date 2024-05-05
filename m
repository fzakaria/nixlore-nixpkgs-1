From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix switching from dbus-broker to dbus
Date: Sun, 05 May 2024 16:14:04 +0000
Message-ID: <309068.c2094864771@nixpkgs.nixlore.dev>
In-Reply-To: <309068@nixpkgs.nixlore.dev>
References: <309068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309068#issuecomment-2094864771
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So @MatthewCroughan's situation is another one - he's on 23.11 and explicitly set dbus-broker trying to workaround an issue he wasn't affected with, and switching back from there was his issue. Once tested, this PR should be cherry-picked to stable too, to fix switching behaviours for people opting in and out of dbus-broker on 23.11.

Regarding testing this PR, I'll try to test it this evening or tomorrow with some of my systems that already got migrated to dbus-broker, seeing if with this PR they get moved back to dbus for the next reboot, without breaking during activation.
