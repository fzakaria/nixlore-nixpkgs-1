From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ceph: Add NixOS VM tests for client functionality (rados, CephFS, RGW, RDB)
Date: Fri, 27 Jun 2025 10:19:20 +0000
Message-ID: <420491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420491
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in https://github.com/NixOS/nixpkgs/pull/420380#issuecomment-3010932702 our NixOS VM tests for Ceph currently cover only cluster health, not actual client tests. It would be great to add those.

* `rados` object operations such as [`get`/`put`](https://docs.ceph.com/en/squid/man/8/rados/#pool-specific-commands)
* CephFS
  * [ ] with kernel mount
  * [ ] with `ceph-fuse`
* [ ] RGW (S3 object storage)
* [ ] RDB (block devices)
* [ ] Add back a test for OSD creation without `ceph-volume`, as I requested on: https://github.com/NixOS/nixpkgs/pull/560576#pullrequestreview-5337559248

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420491
