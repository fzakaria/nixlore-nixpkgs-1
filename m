From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update posgresql major failed followed by https://wiki.nixos.org/wiki/PostgreSQL
Date: Sun, 20 Oct 2024 03:21:49 +0000
Message-ID: <349907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349907
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sudo -u postgres pg_upgrade -b "$(nix build --no-link --print-out-paths nixpkgs#postgresql_15.out)/bin" -B /run/current-system/sw/bin -d /data/psql -D /data/psql16

You must have read and write access in the current directory.
Failure, exiting

ls -ls /data
总计 16
8 drwxr-xr-x 11 prehonor users    4096 10月20日 09:35 data_sina
0 drwxr-x---  3 prehonor users      33 10月20日 10:40 pgsql16
4 drwxr-x--- 19 postgres postgres 4096 10月20日 09:43 psql
4 drwxr-x--- 20 postgres postgres 4096 10月20日 11:16 psql16
0 -rw-r--r--  1 prehonor users       0 2023年 2月 7日 test.txt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349907
