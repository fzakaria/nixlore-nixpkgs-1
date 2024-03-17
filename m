From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glfw: 3.3.10 -> 3.4
Date: Sun, 17 Mar 2024 23:29:25 +0000
Message-ID: <293296.c2002657290@nixpkgs.nixlore.dev>
In-Reply-To: <293296@nixpkgs.nixlore.dev>
References: <293296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293296#issuecomment-2002657290
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it works great with gnome and plasma 6 on nvidia 550.54.14 - which is probably one of the larger edge cases - so i'd be surprised if it's broken anywhere else

Extremely weird... I'm running Plasma 6 Wayland with a RTX 2060 (Vulkan_beta build v550.40.55) and it flickers to death for me. Maybe it could be because I'm using the vulkan_beta drivers and not the latest or the production drivers?

> could you run from the branch directly with this expression (and nix run -f <file>.nix)? this is what works locally for me (note: this should only require building glfw, not all of prism)

Gave it a try but it still crashes for me with that window icon error still.. I'm gonna go and switch my nvidia drviers just in case

Also here's my NixOS flake if it helps any: https://github.com/NovaViper/NixConfig
