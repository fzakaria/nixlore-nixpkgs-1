From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Tue, 25 Jun 2024 23:49:53 +0000
Message-ID: <318552.c2190217958@nixpkgs.nixlore.dev>
In-Reply-To: <318552@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#issuecomment-2190217958
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So `WAYLAND_DISPLAY= doomsday` currently freezes when you push the select wad button with `Cannot mix incompatible Qt library (5.15.14) with this library (5.15.12)`, just checking that this is known.

You probably have Qt libraries installed in your system that are older than the ones available in `master`, which is what Doomsday (in this PR) is built against. Maybe try updating your system and running it again?
