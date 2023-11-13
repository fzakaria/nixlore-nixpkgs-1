From: "elijahimmer" <elijahimmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/cosmic: init; nixos/cosmic-greeter: init
Date: Mon, 13 Nov 2023 00:08:13 +0000
Message-ID: <267099.c1807292227@nixpkgs.nixlore.dev>
In-Reply-To: <267099@nixpkgs.nixlore.dev>
References: <267099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267099#issuecomment-1807292227
X-GitHub-Login: elijahimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to place this project in `nixos/modules/services/desktops/`? From all I can tell, Cosmic is not a X11 desktop, nor does it have X11 support (other than xwayland)?

I do think that maybe there should be a `nixos/modules/services/desktops/wayland` or `nixos/modules/services/wayland/desktops/` just so that when there is another protocol or something that comes out that we have a structure to separate it as we have done with X11 sofar.
