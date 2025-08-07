From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall configuration within a network namespace
Date: Thu, 07 Aug 2025 20:45:47 +0000
Message-ID: <372414.c3165657604@nixpkgs.nixlore.dev>
In-Reply-To: <372414@nixpkgs.nixlore.dev>
References: <372414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372414#issuecomment-3165657604
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe `systemd-networkd` nor `NetworkManager` ever interact with network namespaces. Maybe there could be a compatibility layer between the NixOS options (ex. `networking.interfaces`, `networking.vlans`) and the `ifstate` options. Then we could "backport" options over.
