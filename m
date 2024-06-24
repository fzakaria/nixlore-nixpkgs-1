From: "mariaa144" <mariaa144@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad-vpn "APP IS OUT OF SYNC" after 24.05 upgrade
Date: Mon, 24 Jun 2024 15:40:08 +0000
Message-ID: <321971.c2186870520@nixpkgs.nixlore.dev>
In-Reply-To: <321971@nixpkgs.nixlore.dev>
References: <321971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321971#issuecomment-2186870520
X-GitHub-Login: mariaa144
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the wiki and added `services.mullvad-vpn.package = pkgs.mullvad-vpn;`. Now I don't have `mullvad` installed anymore and I don't have the error anymore on my app.

https://nixos.wiki/wiki/Mullvad_VPN
