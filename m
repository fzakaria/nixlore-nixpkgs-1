From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use networkd by default for lxd/incus images
Date: Thu, 08 Feb 2024 16:21:22 +0000
Message-ID: <287269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287269
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We should discourage the use of `useDHCP` in favor of networkd configurations. Update the lxd/incus image and initial configurations to natively use networkd in all four here:

https://github.com/NixOS/nixpkgs/tree/6f5673f731614db0f22d9af504ac844a1112a17c/nixos/maintainers/scripts/lxd

@NixOS/lxc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287269
