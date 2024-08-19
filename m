From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpaks not working with KDE Discover
Date: Mon, 19 Aug 2024 14:48:11 +0000
Message-ID: <335696.c2296764294@nixpkgs.nixlore.dev>
In-Reply-To: <335696@nixpkgs.nixlore.dev>
References: <335696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335696#issuecomment-2296764294
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added to kdePackages.discover and flatpak to environment.systemPackages = with pkgs within configuration.nix

What happens if instead you enable flatpaks with:

    services.flatpak.enable = true; 

in your `configuration.nix`?
