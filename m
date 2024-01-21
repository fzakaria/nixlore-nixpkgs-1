From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.31.0 -> 0.32.0
Date: Sun, 21 Jan 2024 14:11:45 +0000
Message-ID: <282171.c1902641941@nixpkgs.nixlore.dev>
In-Reply-To: <282171@nixpkgs.nixlore.dev>
References: <282171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282171#issuecomment-1902641941
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a warning for nvidia (?) users, I got the` error 7: importing the supplied dmabufs failed ` https://gitlab.freedesktop.org/mstoeckl/waypipe/-/issues/50 with sway+nvidia so I reverted back to 0.31.0. Not sure who to blame as sway/wayland + nvidia is a tricky thing.
