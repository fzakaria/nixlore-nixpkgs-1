From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyprland: doesn't launch on Asahi Linux due to libgbm
Date: Fri, 17 Jan 2025 01:20:09 +0000
Message-ID: <374408.c2597235551@nixpkgs.nixlore.dev>
In-Reply-To: <374408@nixpkgs.nixlore.dev>
References: <374408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374408#issuecomment-2597235551
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just reading the treewide description, "This will likely break things, but anything broken should be easily noticeable." I would say it should be safe to revert, I couldn't find a single reference to libgbm in hyprland's repository but there are many references to mesa. I use Hyprland's flake so I didn't notice anything from Hyprland in nixpkgs because of that, in the git flake it still uses mesa.
