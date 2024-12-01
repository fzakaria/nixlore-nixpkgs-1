From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 01 Dec 2024 15:42:46 +0000
Message-ID: <354543.c2509830911@nixpkgs.nixlore.dev>
In-Reply-To: <354543@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#issuecomment-2509830911
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does that actually work / is that the recommended way to install fonts now?

IMHO both ways are not very sound, because the packages themselves reside in the very unstable branches until now. My recommendation is either to inject the bleeding-edge Nixpkgs only into where you need packages from it (using extra flake inputs or `builtins.getFlake` or just fetching the repo), or to install them in your user profile, and [let Fontconfig know them](https://wiki.nixos.org/wiki/Fonts#Let_Fontconfig_know_the_fonts_within_your_Nix_user_profile), which is the method I'm currently using personally.
