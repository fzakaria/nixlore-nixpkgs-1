From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Sat, 21 Sep 2024 17:56:35 +0000
Message-ID: <322970.c2365269285@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2365269285
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the xdg-desktop-portal problem which I cannot comment on I do not think it is possible to run zoom w/ wayland unless you're using a supported OS. So, many of us wrap zoom and unset XDG_SESSION_TYPE and WAYLAND_DISPLAY to make sure it runs as an xwayland app  (or modify the binary as @jarjee has done to include nixos in the supported OS list) (see https://github.com/NixOS/nixpkgs/issues/107233 for more details).
