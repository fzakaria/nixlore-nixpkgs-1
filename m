From: "max-baz" <max-baz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: build from source
Date: Mon, 29 Jul 2024 22:20:11 +0000
Message-ID: <319579.c2257107482@nixpkgs.nixlore.dev>
In-Reply-To: <319579@nixpkgs.nixlore.dev>
References: <319579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319579#issuecomment-2257107482
X-GitHub-Login: max-baz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the fact that sound, microphone and screensharing are not working, is a huge road block that would prevent upstreaming it... (still the case on 7.16.0, [I just updated](https://github.com/maximbaz/dotfiles/commit/251511333c11b91677f95984c53f8dfe04f1530e)). 

Also, full credit goes to Colin who has done all this amazing work and continues to maintain it - see for example the most recent commits here: https://git.uninsane.org/colin/nix-files/src/branch/master/pkgs/additional/signal-desktop-from-src. All I am doing is copy-pasting his work, and fixing the build warnings as they pop up. I don't know why he gets a different hashsum than I do, why I need to update it.

By the way, just before NixOS I was running Fedora on my aarch64, and there's a package for Signal Desktop being built from source, from the latest version, that worked perfectly and had audio and screensharing working, here's the source code:

https://github.com/useidel/signal-desktop-fedora/blob/main/signal-desktop.spec

Maybe it also can be used for some inspiration, and to get the last bits of issues fixed?
