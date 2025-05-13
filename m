From: "jim3692" <jim3692@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container: Add support for EXTRA_NSPAWN_FLAGS in `nixos-container create`
Date: Tue, 13 May 2025 21:18:18 +0000
Message-ID: <406865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406865
X-GitHub-Login: jim3692
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to have the ability to add `EXTRA_NSPAWN_FLAGS` to NixOS Containers that are created using the `nixos-container create` command.

This would allow to add bind mounts or capabilities to the resulting nspawn call.

I see that the resulting config is currently limited to the following fields:
https://github.com/NixOS/nixpkgs/blob/67202a3b4be80f0f472ad430e7d12625acb42f8c/pkgs/by-name/ni/nixos-container/nixos-container.pl#L255-L263

---
GitHub: https://github.com/NixOS/nixpkgs/issues/406865
