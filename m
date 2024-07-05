From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Fri, 05 Jul 2024 22:25:14 +0000
Message-ID: <307068.c2211469971@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2211469971
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey guys, just here to remind that the IPForward= switch in systemd.network is renamed and splitted into IPv4Forwarding= and IPv6Forwarding=. See release note for systemd 256.1. This may cause trouble in the template of systemd.network.\<name\> module. See also [the documentation](https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#IPv4Forwarding=).
