From: "Silverdev2482" <Silverdev2482@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Klipper flash script is broken
Date: Sat, 13 Jan 2024 18:57:59 +0000
Message-ID: <279552.c1890711976@nixpkgs.nixlore.dev>
In-Reply-To: <279552@nixpkgs.nixlore.dev>
References: <279552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279552#issuecomment-1890711976
X-GitHub-Login: Silverdev2482
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to reproduce this, at least on nixos-unstable with an avr file for an ender 3. I suspect [this commit](https://github.com/NixOS/nixpkgs/commit/546ac6ab8859be32885d527f1f7d2464ea6c4046) has broke this so I am trying with the [one right before it ](https://github.com/NixOS/nixpkgs/commit/4166d6026065b381ae0bb43ed10fcba2103238c4) and seeing if it fixes it. I am back a few hours later after writing this comment, this does not fix it.
