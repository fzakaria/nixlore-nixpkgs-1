From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.65 -> 0.66, iwd: 2.17 -> 2.18
Date: Wed, 05 Jun 2024 22:00:31 +0000
Message-ID: <317558.c2151030592@nixpkgs.nixlore.dev>
In-Reply-To: <317558@nixpkgs.nixlore.dev>
References: <317558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317558#issuecomment-2151030592
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails new dbus test `dbus-daemon[8603]: Failed to start message bus: Failed to lookup host/port: "*:14046": Name or service not known (-2)`

Added a local revert for newly added test in https://git.kernel.org/pub/scm/libs/ell/ell.git/patch/?id=7863e06b18b9cce56392b65928e927297108337d

I think we are hitting this `dbus` bug: https://gitlab.freedesktop.org/dbus/dbus/-/issues/28

Ready for review.
