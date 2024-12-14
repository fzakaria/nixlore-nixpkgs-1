From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: fix when ipv6 is disabled
Date: Sat, 14 Dec 2024 11:55:34 +0000
Message-ID: <362568.c2543074765@nixpkgs.nixlore.dev>
In-Reply-To: <362568@nixpkgs.nixlore.dev>
References: <362568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362568#issuecomment-2543074765
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks ok. Anyway, in 2024 disabling IPv6 is wrong, independently of what you may be trying to achieve.
I'm sure `networking.enableIPv6` will be removed at some point.
