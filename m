From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-color-emoji: TTF file is broken / incompatible with some apps
Date: Mon, 07 Apr 2025 12:31:03 +0000
Message-ID: <396793.c2783176311@nixpkgs.nixlore.dev>
In-Reply-To: <396793@nixpkgs.nixlore.dev>
References: <396793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396793#issuecomment-2783176311
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The weird thing is: this issue reproduces since forever. `f2ea252d23ebc9a5336bf6a61e0644921f64e67c` has it, which is [the oldest noto-fonts-color-emoji build I could find](https://hydra.nixos.org/build/235130991). Despite that, I only started visually observing the issue after the last update. I wonder if something broke in Firefox that revealed the problem.
