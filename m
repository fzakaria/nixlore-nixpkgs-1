From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: make it easier to override Persistent setting of timers
Date: Fri, 21 Feb 2025 13:57:37 +0000
Message-ID: <373318.c2674621563@nixpkgs.nixlore.dev>
In-Reply-To: <373318@nixpkgs.nixlore.dev>
References: <373318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373318#issuecomment-2674621563
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a lot of inconsistency between modules in terms of how systemd timers/configs are handled; it's of course not a blocker but each time it's another gotcha / look at the code moment when modifying my system config. Getting that straightened out would  be a major effort (which I unfortunately do not have the bandwidth for, if it would even be a good idea to do it in the first place).
