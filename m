From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix missing patch for Ceph with dmcrypt
Date: Sat, 31 Aug 2024 15:57:23 +0000
Message-ID: <335684.rc1739769331@nixpkgs.nixlore.dev>
In-Reply-To: <335684.rc1739721558@nixpkgs.nixlore.dev>
References: <335684@nixpkgs.nixlore.dev> <335684.rc1739721558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335684#discussion_r1739769331
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix b/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix

Ah, I see. It was only the maintainer list change

```diff
-      maintainers = [ benaryorg nh2 ];
+      maintainers = [
+        benaryorg
+        nh2
+      ];
```

that was accidental and already removed again in https://github.com/NixOS/nixpkgs/pull/338619/files
