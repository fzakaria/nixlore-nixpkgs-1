From: "0xDubdub" <0xDubdub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: 2023.6 -> 2024.1
Date: Mon, 01 Apr 2024 18:47:07 +0000
Message-ID: <298436.c2030343904@nixpkgs.nixlore.dev>
In-Reply-To: <298436@nixpkgs.nixlore.dev>
References: <298436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298436#issuecomment-2030343904
X-GitHub-Login: 0xDubdub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changelog](https://github.com/mullvad/mullvadvpn-app/releases/tag/2024.1) looks good and mentions no backward incompatibilities. 

The network interface has been renamed. No more [workarounds](https://discourse.nixos.org/t/connected-to-mullvadvpn-but-no-internet-connection/35803/12) needed to get Wireguard working alongside NetworkManager.
