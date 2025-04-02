From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Wed, 02 Apr 2025 10:42:19 +0000
Message-ID: <347605.c2772163573@nixpkgs.nixlore.dev>
In-Reply-To: <347605@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#issuecomment-2772163573
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > CC @in-a-dil-emma @gmodena if they want to chime in.
> 
> This looks like a great effort!
> 
> However, I’d like to understand the governance and decision-making process for adding this capability. I see a risk of introducing a non-trivial maintenance burden by providing an alternative packaging system inside `nixpkgs`.
> 
> If you decide to go down this route, what capabilities do you plan to implement? Installing and updating apps are part of the lifecycle, but other aspects might not be as straightforward (e.g., installing from flatpakref and bundles). Do you plan to manage overrides?
> 
> Have you considered upstreaming either [nix-flatpak](https://github.com/gmodena/nix-flatpak) (disclaimer: I'm the author/maintainer) or [declarative-flatpak](https://github.com/in-a-dil-emma/declarative-flatpak) instead of re-implementing from scratch? Both offer a number of features that you'd eventually end up reimplementing here. There's a risk IMHO of fragmentation of what's offered in-and-out tree.

I wouldn't mine nix-flatpak being upstreamed. :3
