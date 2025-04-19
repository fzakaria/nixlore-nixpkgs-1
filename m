From: "Mr-Andersen" <Mr-Andersen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: Composing Wireguard and Port Forwarding idiomatically
Date: Sat, 19 Apr 2025 14:20:10 +0000
Message-ID: <400084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400084
X-GitHub-Login: Mr-Andersen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be impossible to set up both WireGuard server and port forwarding at the same time. [WG tutorial on wiki](https://wiki.nixos.org/wiki/WireGuard#Server_setup) includes this: `networking.nat.externalInterface = "eth0";` and [tutorial for port forwarding](https://wiki.nixos.org/wiki/Networking#Port_forwarding) this: `networking.nat.externalInterface = "wg0";`. This declarations conflict with each other.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/400084
