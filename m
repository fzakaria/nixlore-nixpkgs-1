From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty 0.34.0 causing segfault on Hyprland (unstable)
Date: Wed, 17 Apr 2024 00:39:53 +0000
Message-ID: <304662.c2060122268@nixpkgs.nixlore.dev>
In-Reply-To: <304662@nixpkgs.nixlore.dev>
References: <304662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304662#issuecomment-2060122268
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce this on Hyprland 0.39.1 @ 79a139c9495568f69dd995bce1ca579247a98a17 and on Kitty 0.34.0

![image](https://github.com/NixOS/nixpkgs/assets/15855440/c7563ca6-958d-44a2-b9a4-7d2aab9f1c75)

Are you able to run `strace kitty` and post it's output?
