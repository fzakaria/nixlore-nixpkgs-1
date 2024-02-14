From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.89 -> 2.90
Date: Wed, 14 Feb 2024 14:31:14 +0000
Message-ID: <288666.c1943905426@nixpkgs.nixlore.dev>
In-Reply-To: <288666@nixpkgs.nixlore.dev>
References: <288666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288666#issuecomment-1943905426
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build tested after rebasing it on master. Builds on the four supported platforms. Static fails somewhere in nftables. The passthru tests are fine, except for the kubernetes ones, that fail elsewhere.
