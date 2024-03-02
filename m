From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: move out of x11
Date: Sat, 02 Mar 2024 14:05:11 +0000
Message-ID: <292141.c1974804859@nixpkgs.nixlore.dev>
In-Reply-To: <292141@nixpkgs.nixlore.dev>
References: <292141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292141#issuecomment-1974804859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH, I would be all for moving everything that supports Wayland out of the xservice/x11 directory, where would Wayland-only DE go, though? E.g. COSMIC?

Yes but let's start somewhere and then go from there to the other bits.

We just strip xserver from the options path. Then the options don't mention a specific display technology.
