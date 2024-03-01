From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: move out of x11
Date: Fri, 01 Mar 2024 22:12:21 +0000
Message-ID: <292141.c1974001619@nixpkgs.nixlore.dev>
In-Reply-To: <292141@nixpkgs.nixlore.dev>
References: <292141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292141#issuecomment-1974001619
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you add a sentence or two in the commit msg about how are you giving it a justice?
> 
> By moving the options from `services.xserver.desktopManager.plasma6` to `services.desktopManager.plasma6`.

TBH, I would be all for moving everything that supports Wayland out of the xservice/x11 directory, where would Wayland-only DE go, though? E.g. COSMIC?
