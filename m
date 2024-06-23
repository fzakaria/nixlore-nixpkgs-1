From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard service does not have an option for a config file
Date: Sun, 23 Jun 2024 18:32:29 +0000
Message-ID: <321950.c2185263913@nixpkgs.nixlore.dev>
In-Reply-To: <321950@nixpkgs.nixlore.dev>
References: <321950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321950#issuecomment-2185263913
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the last people that touched the wireguard module though

ah, i think i see the confusion: we are, but only on the [release-24.05](https://github.com/NixOS/nixpkgs/blob/release-24.05/nixos/modules/services/networking/wireguard.nix) branch, while on [master](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/wireguard.nix) there's newer commits.

anyways, if you need `wg-quick` features: have you looked at the [`networking.wg-quick`](https://search.nixos.org/options?channel=unstable&query=networking.wg-quick) options?
