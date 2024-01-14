From: "Silverdev2482" <Silverdev2482@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Klipper flash script is broken
Date: Sun, 14 Jan 2024 16:02:47 +0000
Message-ID: <279552.c1890991683@nixpkgs.nixlore.dev>
In-Reply-To: <279552@nixpkgs.nixlore.dev>
References: <279552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279552#issuecomment-1890991683
X-GitHub-Login: Silverdev2482
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to work on it together, although I have personally forked nixpkgs but I'm not that comfortable with git and making PRs. I tried adding gcc-arm-embedded to the klipper-firmware package. That however had no result, I suspect I needed to add gcc-arm-embedded to buildInputs. The nixpkgs fork is on my home network, and I don't have a VPN to my home network and it is powered off so I won't be able to work on this for the next few hours. I also am not sure how to properly fix the package as it wants to overwrite itself. I also got stumped at [this error manually compiling](https://github.com/NixOS/nixpkgs/files/13932116/log.txt) so I'm hoping that this same thing won't happen when I try fixing the package.
