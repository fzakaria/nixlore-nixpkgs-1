From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Agree on a name for hardware.graphics
Date: Mon, 01 Jul 2024 13:12:14 +0000
Message-ID: <323675.c2200107548@nixpkgs.nixlore.dev>
In-Reply-To: <323675@nixpkgs.nixlore.dev>
References: <323675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323675#issuecomment-2200107548
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can fix that on non-NixOS too, if we just load the drivers from normal locations like /usr

H'm, this has far-going consequences. To clarify, you're suggesting that we selectively let loaders like `libglvnd` scan `/usr`, or that we extend `addDriverRunpath` to patchelf all of Nixpkgs this way?
