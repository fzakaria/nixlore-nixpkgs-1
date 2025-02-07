From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigpemu: 1.17 -> 1.18, fix metadata
Date: Fri, 07 Feb 2025 21:57:31 +0000
Message-ID: <373863.c2644202903@nixpkgs.nixlore.dev>
In-Reply-To: <373863@nixpkgs.nixlore.dev>
References: <373863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373863#issuecomment-2644202903
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just as a sanity check: is `hardware.graphics.enable` set to `true`?

[Yep.](https://github.com/keenanweaver/nix-config/blob/3164e8bcba65875e7574272d3dbcd0bd654ddeaf/modules/profiles/desktop.nix#L47) I do play around with my config a lot, so it's probably some weird thing I'm doing. Nothing is coming top of mind as to what could cause this. (And yes, I've rebooted.)
