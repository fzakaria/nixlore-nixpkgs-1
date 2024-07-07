From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Sun, 07 Jul 2024 22:11:43 +0000
Message-ID: <316526.c2212593166@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2212593166
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 Those sound like feedback for the actual tool (the v2 version) rather than the packaging. I would probably use the project's issue tracker.

https://github.com/yuezk/GlobalProtect-openconnect/issues

HIP reports are not enforced by all gateways but looks like yours enforces them. The experience you have needing to dig out the hipreport script is normal. It's hard to pin just one script because a gateway's enforcement policies demand modifications.

https://www.infradead.org/openconnect/hip.html

v2 is needed over v1 due to Palo Alto Network's constantly changing protocols and v2 keeping up with this.

>the first in-browser login seems to always fail, and immediately launches a second one, which succeeds.

Might be something weird with your gateway involving hip report enforcement and the first request not providing the needed posture report.
