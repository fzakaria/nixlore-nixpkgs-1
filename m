From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] dri-pkgconfig-stub: init, use in Chromium
Date: Sat, 07 Dec 2024 21:02:48 +0000
Message-ID: <362375.c2525309675@nixpkgs.nixlore.dev>
In-Reply-To: <362375@nixpkgs.nixlore.dev>
References: <362375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362375#issuecomment-2525309675
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing ofborg failures when evaluated with darwin.
https://gist.github.com/GrahamcOfBorg/5a40460604eefaa3a811d8c1d2a5b4b6

```
GC_INITIAL_HEAP_SIZE=16g nix-env -f =(curl -s https://raw.githubusercontent.com/NixOS/ofborg/released/ofborg/src/outpaths.nix) -qaP --no-name --argstr path $PWD/. --arg checkMeta false --show-trace > /dev/null
```
