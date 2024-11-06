From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add an option to control the inclusion of xdg-desktop-portal-gtk
Date: Wed, 06 Nov 2024 17:36:25 +0000
Message-ID: <354021.c2460391466@nixpkgs.nixlore.dev>
In-Reply-To: <354021@nixpkgs.nixlore.dev>
References: <354021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354021#issuecomment-2460391466
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this portal pulls in a huge amount of dependencies and I want to be able to disable it. But since we import the generic wayland module internally in the module, I cannot easily change the options passed to it.

Maybe other compositors could also use such an option, but I'm not using those so I don't know about them.
