From: "sjamaan" <sjamaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use pbkdf2 in luksFormat example in manual
Date: Fri, 05 Jul 2024 07:20:52 +0000
Message-ID: <324753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324753
X-GitHub-Login: sjamaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When installing NixOS from a minimal image, the manual is available for reading, but the instructions won't work if you intend to boot from the partition.

See also the discourse topic here: https://discourse.nixos.org/t/grub-fails-to-decrypt-boot-partition-are-my-configs-at-fault/43709

Power-users who want to use Argon2 will know what to do anyway. This is aimed at helping out hapless users who are stuck on the minimal boot image, reading the manual there.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/324753
base-commit: 0b239e51db821b6164fc007ea98741600bc1f604
