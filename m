From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service network-addresses-<iface>.service fails if an address is already assigned to an interface.
Date: Sun, 02 Jun 2024 20:00:53 +0000
Message-ID: <306841.c2144004043@nixpkgs.nixlore.dev>
In-Reply-To: <306841@nixpkgs.nixlore.dev>
References: <306841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306841#issuecomment-2144004043
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this after updating to 24.05.

On some of my systems I'm setting kernel `ip=` options to setup an interface initially (for remote unlocking of zfs datasets) and since updating to 24.05 the interface service fails to start because this address is already there.
