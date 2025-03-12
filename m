From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: cannot open sign in link
Date: Wed, 12 Mar 2025 18:12:59 +0000
Message-ID: <389300.c2718717023@nixpkgs.nixlore.dev>
In-Reply-To: <389300@nixpkgs.nixlore.dev>
References: <389300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389300#issuecomment-2718717023
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind checking [if the solution in the wiki](https://wiki.nixos.org/wiki/Plex#Clients) fixes this? Setting `xdg.portal.xdgOpenUsePortal = true;` in your NixOS configuration should fix this. [More detail about that here.](https://github.com/NixOS/nixpkgs/issues/341968#issuecomment-2351957987)

There are a couple of other issues related to this you can check out:  https://github.com/NixOS/nixpkgs/issues/349158, https://github.com/NixOS/nixpkgs/issues/341968.

If none of these work, let me know and we can investigate.
