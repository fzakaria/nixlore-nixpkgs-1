From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Agree on a name for hardware.graphics
Date: Mon, 01 Jul 2024 13:05:36 +0000
Message-ID: <323675.c2200093463@nixpkgs.nixlore.dev>
In-Reply-To: <323675@nixpkgs.nixlore.dev>
References: <323675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323675#issuecomment-2200093463
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hardware.userSpaceDrivers (too long, but relatively unambiguous)

My argument for `impure-drivers` is that there are "userspace drivers" which we link purely and they just work. Ideally, we shouldn't be needing an option like `hardware.opengl.enable`, and we shouldn't be needing `/run/opengl-driver`. But we do, so we grant ourselves this one ugly hack, and we provide a convenience option for NixOS users to support this semi-impure Nixpkgs software automatically, while non-NixOS users have to deal with wrappers and containers.

I also like `accelerators`/`acceleration`, because then there's nothing to argue about wrt the package set options
