From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gg-jj: gtk error dispatching to wayland display
Date: Wed, 04 Jun 2025 15:28:02 +0000
Message-ID: <413937.c2940466210@nixpkgs.nixlore.dev>
In-Reply-To: <413937@nixpkgs.nixlore.dev>
References: <413937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413937#issuecomment-2940466210
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Epiphany runs. Should I submit this to WebkitGTK and/or kwin then?

> Either way, this is not specific to gg

I think gg used to work on my setup, could be since an upgrade. I don't use gg often enough so I probably don't have a working NixOS generation around anymore... I do remember that `gg` hasn't had any updates since it did work so I am at a loss here. I could try stable 24.11, which is 6.2: https://search.nixos.org/packages?channel=24.11&show=kdePackages.kwin

Edit: might also be a problem that I have an Nvidia card
