From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 0.12.3 -> 0.13.0
Date: Fri, 29 Dec 2023 15:33:47 +0000
Message-ID: <277316.r1799062610@nixpkgs.nixlore.dev>
In-Reply-To: <277316@nixpkgs.nixlore.dev>
References: <277316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277316#pullrequestreview-1799062610
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, overall.  I'm not super keen on `postPatch`'s complexity, but it doesn't seem possible (yet?) to leverage upstream's `Makefile` instead.

The suggestion is just that, I'm OK with whichever version the drv's maintainers prefer.

Reviewed-by: nicoonoclaste <nicoonoclaste@users.noreply.github.com>
