From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluetooth.nix: "attribute 'formats' missing"
Date: Mon, 01 Apr 2024 09:09:46 +0000
Message-ID: <300647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300647
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/50b366d82b163af0eaf4c8968fea329e90633b6a/nixos/modules/services/hardware/bluetooth.nix#L12

This line fails for me with "error: attribute 'formats' missing" when rebuilding my system.

---

I am in the process of transforming my system config to flakes and right now my rebuild fails because of the above line with above error.
I don't know how to investigate this, can someone have a look?

---

Pinging committers of the "formats" stuff as well as the bluetooth stuff:

@benaryorg @peterhoeg @h7x4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300647
