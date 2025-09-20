From: "Nick1296" <Nick1296@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Sat, 20 Sep 2025 18:49:51 +0000
Message-ID: <344025.c3315169927@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-3315169927
X-GitHub-Login: Nick1296
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Spatchy @wiessall Thanks for checking, I was mostly relying on the `programs.kde-pim` option in nixpkgs and I can still confirm that my calendar widget show no calendar events, trying with a local calendar (nixpkgs unstable, akonadictl v6.5.1 and plasmashell 6.4.5)
