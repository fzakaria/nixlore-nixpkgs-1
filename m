From: "max-baz" <max-baz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: build from source
Date: Thu, 18 Jul 2024 19:05:08 +0000
Message-ID: <319579.c2237339610@nixpkgs.nixlore.dev>
In-Reply-To: <319579@nixpkgs.nixlore.dev>
References: <319579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319579#issuecomment-2237339610
X-GitHub-Login: max-baz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a [signal-desktop-from-src](https://git.uninsane.org/colin/nix-files/src/commit/9f26ad40f96b9c431adefae9faffc0aa6346ef0e/pkgs/additional/signal-desktop-from-src) package on the NUR, maybe that could be useful?

With a couple of trivial changes, it builds and launches, chatting works, webcam in calls works, only PipeWire connection is broken (i.e. there is no screenshare and audio) compared to the expired version from Signal-Desktop-Mobian repo (on my setup, sway + xdg-desktop-portal-wlr + wireplumber).
