From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: WakeOnLan dependency on systemd.network is not clear to users
Date: Mon, 16 Dec 2024 20:39:15 +0000
Message-ID: <323956.c2546692673@nixpkgs.nixlore.dev>
In-Reply-To: <323956@nixpkgs.nixlore.dev>
References: <323956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323956#issuecomment-2546692673
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's weird is that the "normal" scripted networking in NixOS (without using systemd-networkd) was working fine with WoL until around last month.  As I reported in what is probably a duplicate issue of this one at this point ( https://github.com/NixOS/nixpkgs/issues/339082 ), this was working fine without also using systemd-networkd, but recently broke, at least on all of my affected systems.
