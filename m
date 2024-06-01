From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: etcd_3_5: update script is broken
Date: Sat, 01 Jun 2024 20:31:48 +0000
Message-ID: <316509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316509
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

etcd_3_5: update script is broken

Error logs:
https://r.ryantm.com/log/etcd_3_5/2023-05-12.log

New version `3.5.14` is available. (I could manually do the bump, but I think the update script should be fixed instead.)

I think the error is related to etcd being a `symlinkJoin` and `src` being unavailable there.

References:
* https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/etcd/3.5/default.nix
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/etcd/3.5/update.sh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316509
