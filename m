From: "simon-bueler" <simon-bueler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 26 Oct 2024 20:56:38 +0000
Message-ID: <347222.c2439733961@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2439733961
X-GitHub-Login: simon-bueler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had somewhat of a similar problem while switch rebuilding with all my cores. It would get stuck and I had to use specify less cores for building. Not sure if that works with nix-build, but may be worth a try. `sudo nixos-rebuild switch --cores <num>`

Tried `sudo nix-build -A zen-browser --cores 6 -j 6`, but still used all cores. Seems the build ignores these options.
