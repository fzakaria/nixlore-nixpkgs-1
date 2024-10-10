From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xdg-desktop-portal-gtk: Enable all default portals unconditionally
Date: Thu, 10 Oct 2024 13:48:52 +0000
Message-ID: <345979.c2405150471@nixpkgs.nixlore.dev>
In-Reply-To: <345979@nixpkgs.nixlore.dev>
References: <345979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345979#issuecomment-2405150471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only GNOME, Deepin and Cinnamon were disabling pulling in the extra dependencies.

I wanted to use that for Plasma, too, to avoid all the extra dependencies. IMO it is not acceptable for plasma to depend on so many gnome things for a feature which doesn't even work there or are not even required.

> We do not really need the whole package, just the settings schemas so if someone managed to create a dummy package it might be fine.

#347739
