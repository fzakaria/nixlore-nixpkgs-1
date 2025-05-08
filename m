From: "poseidon-rises" <poseidon-rises@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkmanager: Add wait-online option
Date: Thu, 08 May 2025 01:19:09 +0000
Message-ID: <405109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405109
X-GitHub-Login: poseidon-rises
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option `networking.networkmanager.wait-online.enable` to disable the `NetworkManager-wait-online` service. This service will pause the boot process after NetworkManager starts up until it has connected to a network. This is in a similar vein to the `systemd.network.wait-online.enable` option, which has a similar function but for systemd-networkd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405109
