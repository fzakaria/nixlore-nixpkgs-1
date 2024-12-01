From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gnome: add missing nautilus dependency
Date: Sun, 01 Dec 2024 21:31:25 +0000
Message-ID: <360101.c2510259988@nixpkgs.nixlore.dev>
In-Reply-To: <360101@nixpkgs.nixlore.dev>
References: <360101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360101#issuecomment-2510259988
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR.

Do you have an example of situation where the portal does not work? `xdg-desktop-portal-gnome` is only relevant in GNOME Shell, where Nautilus will be installed by the NixOS module out of the box (unless excluded by the user).

We do not generally like `propagatedUserEnvPkgs` because it is too broad on one hand, while not really working in many contexts. Instead, we prefer to use NixOS modules as the form of late binding.
