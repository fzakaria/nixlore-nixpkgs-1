From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Enable networkd by default
Date: Fri, 03 Nov 2023 14:06:42 +0000
Message-ID: <264967.c1792500747@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967#issuecomment-1792500747
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just jumping in so forgive me if there are already plans to deal with this, but from my experience, having both `systemd-networkd` and `dhcpcd` enabled by default causes issues with (at least) DHCP and IPv6, leading to the system being unable to set an IPv6 address on the relevant interface.
I had to disable `dhcpcd` after enabling `systemd-networkd` for my system to properly deal with DHCP and IPv6. Are there any plans to disable `dhcpcd` by default now, or is there any other way to solve this issue?
