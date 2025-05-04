From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tor: add option for obfs 4 port
Date: Sun, 04 May 2025 10:41:08 +0000
Message-ID: <404090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404090
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to specify the port of the obfs4 plugin because I need to add a NAT rule for it in my router.

According to the manual, that would have to go with:
```
# (Optional) Listen on the specified address/port for obfs4 connections as
# opposed to picking a port automatically.
#ServerTransportListenAddr obfs4 0.0.0.0:443
```
https://github.com/Yawning/obfs4

But ServerTransportListenAddr is not an option in the tor nixos module today.

@ju1m 

I'm running nixos 24.11.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404090
