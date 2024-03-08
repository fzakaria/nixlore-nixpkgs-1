From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorganizing Wayland specific NixOS modules
Date: Fri, 08 Mar 2024 21:49:25 +0000
Message-ID: <267134.c1986467992@nixpkgs.nixlore.dev>
In-Reply-To: <267134@nixpkgs.nixlore.dev>
References: <267134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267134#issuecomment-1986467992
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is marked with "9.needs: community feedback", but it's not really clear, what to discuss here. It's pretty clear that a major refactor for configuration of graphical environments in NixOS is long overdue, and I think that everyone is on board, that **something** has to be done.

So this means, that what we should be discussing next is all the nitty-gritty details of how exactly do we want to do this refactor. Separate `services.xserver` and `services.wayland`? A common `services.graphical`? How to handle graphical environments that support both `xserver` and `wayland`? Should we keep the `desktopManager` vs `windowManager` separation? We should also probably get input from codeowners/maintainers of each affected subsystem and graphical environment.

I think that it's practically impossible to discuss the specifics in individual issues in nixpkgs. Also, there is a lot of noise in nixpkgs, so discussions here have much lower exposure to members of the community. Maybe, this issue warrants an [RFC](https://github.com/NixOS/rfcs)?
