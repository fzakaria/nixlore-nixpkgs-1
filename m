From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Collabora
Date: Fri, 24 May 2024 17:22:54 +0000
Message-ID: <308151.c2130038289@nixpkgs.nixlore.dev>
In-Reply-To: <308151@nixpkgs.nixlore.dev>
References: <308151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308151#issuecomment-2130038289
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I just need to build a `chroot` environment with `buildFHSEnv`

Could you elaborate on why? If it's packaged natively, you shouldn't require any such hacks.

>  The actual issue I came across is that collabora expects to run an each tab/window process in a chroot environment

Could it perhaps be possible to run each as a systemd service instance?

Similar to how systemd-coredumpd creates i.e. `systemd-coredump@7-1086852-0.service`s.
