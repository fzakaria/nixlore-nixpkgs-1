From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mullvad{,-vpn}: 2025.{6,3} -> 2025.7, openvpn-mullvad: 2.6.0 -> 2.6.8
Date: Sat, 05 Jul 2025 03:18:10 +0000
Message-ID: <422561.c3037823997@nixpkgs.nixlore.dev>
In-Reply-To: <422561@nixpkgs.nixlore.dev>
References: <422561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422561#issuecomment-3037823997
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is hopefully a simple fix; the Linux failure seems more daunting; looks like the app now wants a chrome sandbox inside the Nix store. (but I haven't really looked too closely into it yet; been busy in another PR)
