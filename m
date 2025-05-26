From: "Nick1296" <Nick1296@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Plasma6 Screenshare Portal is not avalible on KDE for wayland (and other applications)
Date: Mon, 26 May 2025 16:21:34 +0000
Message-ID: <407809.c2910213454@nixpkgs.nixlore.dev>
In-Reply-To: <407809@nixpkgs.nixlore.dev>
References: <407809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407809#issuecomment-2910213454
X-GitHub-Login: Nick1296
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found a workaround that might be relevant to to this issue:

In my case the screensharing problems was due to [this](https://github.com/nix-community/home-manager/issues/7124) bug in home manager.

And I ended up fixing it by adding [this](https://github.com/nix-community/home-manager/issues/7124#issuecomment-2910209291) to my home-manager configuration.

I tested both discord and zoom on nixos-unstable and screensharing seems to be working properly, so hopefully this can help other people too!
