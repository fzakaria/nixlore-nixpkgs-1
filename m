From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee not working
Date: Thu, 25 Jan 2024 09:16:46 +0000
Message-ID: <267540.c1909721501@nixpkgs.nixlore.dev>
In-Reply-To: <267540@nixpkgs.nixlore.dev>
References: <267540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267540#issuecomment-1909721501
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried with 22.11 (using `nixos-rebuild test --override-input nixpkgs nixpkgs/nixos-22.11` with a slightly adapted config) and it worked! Without reboot, without restarting the main X session. I'll try with 23.05 now. Then it is to evaluate if an old X, a with-old-gcc-compiled X or an other kind of modified X solves the problem (which is probably at loading the ancient Nvidia binary module).

Does it work with nouveau somehow?
