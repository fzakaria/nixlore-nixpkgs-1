From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] etcd_3_5: add update script
Date: Wed, 07 Feb 2024 19:14:57 +0000
Message-ID: <287047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287047
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

etcd_3_5: add update script

To test, open `pkgs/servers/etcd/3.5/default.nix` and reset variables:

> version = "3.5.11";
> etcdSrcHash = "";
> etcdServerVendorHash = "";
> etcdUtlVendorHash = "";
> etcdCtlVendorHash = "";

Then, execute:
> pkgs/servers/etcd/3.5/update.sh

It should properly fill fields with latest 3.5.x information.

After merge, watch for logs at:
- https://r.ryantm.com/log/etcd_3_5/

CC @offline @endocrimes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/287047
base-commit: b5e22438aa69f1c25086372d2bc969f3f0ed7171
