From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: Steam's desktop session doesn't invoke systemd unit graphical-session.target
Date: Mon, 23 Jun 2025 17:13:11 +0000
Message-ID: <419121.c2997247531@nixpkgs.nixlore.dev>
In-Reply-To: <419121@nixpkgs.nixlore.dev>
References: <419121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419121#issuecomment-2997247531
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you expand on that topic? I'm unfamiliar with the ecosystem around this aspect of packaging around steam.

Most of the steamos-session bits as shipped in Jovian are extracted from source packages released by Valve, but those don't come with clear licensing terms.

> Would the patch above still be insufficient? I'd be willing to resort to a personal override for patching steam-gamescope, but unsure how that would be succinctly expressed.

It's not just this issue, it's also that the entire session setup is weird and wrong.
