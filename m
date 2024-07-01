From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Agree on a name for hardware.graphics
Date: Mon, 01 Jul 2024 13:09:23 +0000
Message-ID: <323675.c2200101552@nixpkgs.nixlore.dev>
In-Reply-To: <323675@nixpkgs.nixlore.dev>
References: <323675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323675#issuecomment-2200101552
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can fix that on non-NixOS too, if we just load the drivers from normal locations like /usr. I don't like `impure` because that implies there's a pure option, which there isn't. Also, I was going to propose a change following @Atemu's plan (e.g. `hardware.opengl.drivers.mesa.enable = true;`, etc), for the next staging cycle (because it's annoyingly invasive to all the loaders).
