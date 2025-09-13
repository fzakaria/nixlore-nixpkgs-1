From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Sat, 13 Sep 2025 09:10:21 +0000
Message-ID: <341663.c3287879002@nixpkgs.nixlore.dev>
In-Reply-To: <341663@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#issuecomment-3287879002
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would one run this VPN server such that the client could connect to it? So far I have just installed the amneziawg-go

You don't need amneziawg-go if you run linux kernel. Follow this guide https://nixos.wiki/wiki/WireGuard and add 'networking.wireguard.interfaces.<name>.type = "amneziawg";'
