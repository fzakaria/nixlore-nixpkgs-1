From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: use upstream wait-online@ unit
Date: Wed, 04 Dec 2024 02:39:46 +0000
Message-ID: <360319.c2516043638@nixpkgs.nixlore.dev>
In-Reply-To: <360319@nixpkgs.nixlore.dev>
References: <360319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360319#issuecomment-2516043638
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does because if somebody wrote a unit that depended on the old spelling `systemd-network-wait-online@.service` (notice the missing d in what should be `networkd`), it will only print a warning and probably fail at runtime.
