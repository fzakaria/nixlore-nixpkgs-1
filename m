From: "Abaan404" <Abaan404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quartus-prime-lite segfault on startup
Date: Fri, 04 Oct 2024 18:53:43 +0000
Message-ID: <346368.c2394377087@nixpkgs.nixlore.dev>
In-Reply-To: <346368@nixpkgs.nixlore.dev>
References: <346368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346368#issuecomment-2394377087
X-GitHub-Login: Abaan404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running `quartus` gives the same error, looking at `quartus-prime-lite` it seems to be a wrapper shell script that runs `quartus` under bwrap, not sure what its doing.

Im under wayland and running a minimal config with a wm if that helps. Removing all qt related changes doesnt seem to do anything either not sure whats going on. I can set up a [temp repo](https://github.com/Abaan404/dotfiles/tree/27f8ba1993303a1460052f4808fd376fd4ebe9e1) temporarily if that helps (everything nix related is under /nix/) ive only started using nix since last weekend so its very likely I could have messed something up.
