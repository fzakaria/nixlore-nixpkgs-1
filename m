From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Plasma Login Manager
Date: Sat, 10 Jan 2026 15:58:11 +0000
Message-ID: <396125.c3733076884@nixpkgs.nixlore.dev>
In-Reply-To: <396125@nixpkgs.nixlore.dev>
References: <396125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396125#issuecomment-3733076884
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nobbele @acid-bong

https://invent.kde.org/plasma/plasma-login-manager

[The soon coming Fedora 44 replaced SDDM with Plasma Login Manager](https://fedoraproject.org/wiki/Changes/PlasmaLoginManager)

Plasma Login Manager has [no nixpkgs](https://search.nixos.org/packages?channel=unstable&query=Plasma+Login+Manager), [documentation on NixOS Wiki](https://wiki.nixos.org/wiki/KDE) and [no option on NixOS](https://search.nixos.org/options?channel=unstable&query=Plasma+Login+Manager)

Having also personally tested Plasma Login Manager with KDE Plasma (but not on NixOS), I think it is time to package, implement, and document it

Also see https://discourse.nixos.org/t/plasma-login-manager/74135
