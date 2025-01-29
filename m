From: "derpolipp" <derpolipp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-wifi-hotspot: fails to run hostapd
Date: Wed, 29 Jan 2025 11:32:03 +0000
Message-ID: <376608.c2621392655@nixpkgs.nixlore.dev>
In-Reply-To: <376608@nixpkgs.nixlore.dev>
References: <376608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376608#issuecomment-2621392655
X-GitHub-Login: derpolipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have `networking.networkmanager.enable = true;` and no other code in my config: I usually manage my wifi outside Nix, through the KDE system settings. I'll close the issue and find another workaround.
