From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Fri, 18 Oct 2024 15:06:47 +0000
Message-ID: <349079.c2422690913@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#issuecomment-2422690913
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK as for Gnuradio 3.10, I'm optimistic that if me and/or @LunNova will fix `python311Packages.pyqt6` it will be fixed as well. (Don't have time now to dig into that, but here is a build log: https://cache.nixos.org/log/8b01w19ymf8w9grnbsr7vhd1vccgxax2-python3.11-pyqt6-6.7.0.dev2404081550.drv ).

As for ofborg's build timing out for GR 3.8, it also continues on forever locally, so I disabled the tests completely. Let's see it is fixed now:

@ofborg build gnuradio3_8
