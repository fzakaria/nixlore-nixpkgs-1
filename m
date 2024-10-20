From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest nixos unstable fails to build udev-rules
Date: Sun, 20 Oct 2024 09:51:12 +0000
Message-ID: <349975.c2424793109@nixpkgs.nixlore.dev>
In-Reply-To: <349975@nixpkgs.nixlore.dev>
References: <349975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349975#issuecomment-2424793109
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building this from the flake in your github profile but I couldn't reproduce it.
I had to bump the nixpkgs input to unstable (it's on 20.09 in your flake??), and then I built `nixosConfigurations.naunau.config.environment.etc."udev/rules.d".source`, which succeeded.

Could you point me to a branch where you encounter this issue?
