From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sun, 06 Apr 2025 16:21:43 +0000
Message-ID: <395817.c2781498172@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2781498172
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Nix` package manager and `Nixpkgs` are not only used on NixOS but also on other distributions. If say, for example, someone wants to install Cosmic from Nixpkgs on Debian (not an unlikely event IIRC, as in the past some users choose to install bleeding edge software like Hyprland through Nix, as they were not available through their distro's repos).

While I sort of understand the concern here, is there an expectation that system-level packages work outside of NixOS? It seems like trying to run COSMIC through Nix without the module is already hacky to the point where wrapping XWayland isn't fundamentally improving the situation.

It's also worth noting that wrapping XWayland isn't a requirement for XWayland to work on COSMIC in Nix, and to me it still feels like something that the module should be handling rather than the package.
