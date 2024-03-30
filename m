From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Sat, 30 Mar 2024 19:31:23 +0000
Message-ID: <297434.r1970046867@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#pullrequestreview-1970046867
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you should add in the release notes that the module (currently) requires `services.xserver.enable = true;`, or perhaps enable it automatically from the module. As a wayland user, I don't have (or want) xorg installed or enabled, which caused this module to not work. Once I enabled xserver, it works like a charm.
I'm not sure why a TTY display manager would required xorg, but this is why I'm not going to use it even though I like it. If you can find a way to use ly without xorg, I'd be very happy to test again!
