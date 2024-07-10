From: "huwaireb" <huwaireb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift-5.8
Date: Wed, 10 Jul 2024 23:47:08 +0000
Message-ID: <320900.c2221719784@nixpkgs.nixlore.dev>
In-Reply-To: <320900@nixpkgs.nixlore.dev>
References: <320900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320900#issuecomment-2221719784
X-GitHub-Login: huwaireb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stupid question - but is there any workaround for this issue right now?
> 
> As a Nix newbie - this is stopping me from making any changes to my Nix configuration (on my macOS machine), or installing any new packages. But I'm assuming for somebody familiar with Nix, there may be some temporary workaround, or way to get their box going? (e.g. reverting to an older version?)

I don't have the exact commit, so I can't say for unstable. However, it seems to work on [24.05](https://github.com/NixOS/nixpkgs/releases/tag/24.05). So probably that is your bet.
