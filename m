From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn: 2.5.8 -> 2.6.8
Date: Mon, 11 Dec 2023 15:29:52 +0000
Message-ID: <268146.c1850311494@nixpkgs.nixlore.dev>
In-Reply-To: <268146@nixpkgs.nixlore.dev>
References: <268146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268146#issuecomment-1850311494
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixosTests.systemd-initrd-networkd-openvpn` does not seem to evaluate right now.

Can you add some relevant nixos tests to `passthru.tests` and maybe look into fixing that test?
