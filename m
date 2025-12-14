From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Sun, 14 Dec 2025 02:04:01 +0000
Message-ID: <344025.c3650057051@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-3650057051
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Elaborate?

Can't add external accounts to `merkuro-{calendar,contact}`. I planned to use Cal/CardDAV but actually _none_ of the integration options are available. Many of the menu options are also broken (do nothing when clicked, or throw a spurious error).

Or if you're asking why I think it should be scrapped, IMO we shouldn't pretend to support things in nixpkgs that we don't support by virtue of simply not testing these scenarios (e.g. merkuro without plasma, apparently).

https://github.com/user-attachments/assets/c594d65e-8bc6-4e30-952e-1d70e6f69f00

https://github.com/user-attachments/assets/fd4ad3a1-a131-462d-9f02-385e95bfbdee

> [@eclairevoyant](https://github.com/eclairevoyant) it was working for me not long ago and [these](https://gitlab.com/Nick1296/nixos-conf/-/blob/master/nixos/modules/KDE.nix) are my modules for KDE, take a look especially to the modules that are enabled if kde-pim.enable is true. The module you are looking for should be `akonadi-calendar` but I am not 100% sure

My config was posted above, I have all the packages discussed earlier in this thread. I don't plan to use plasma in any case.
