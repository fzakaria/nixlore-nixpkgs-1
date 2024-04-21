From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.2.7 -> 3.3.0; removed patches
Date: Sun, 21 Apr 2024 14:29:11 +0000
Message-ID: <305294.r2013451756@nixpkgs.nixlore.dev>
In-Reply-To: <305294@nixpkgs.nixlore.dev>
References: <305294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305294#pullrequestreview-2013451756
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked to staging-next for testing, builds happily on macos 12 x86_64 along with reverse dependencies `rabbitmq-server` & `rrsync`. Built `pkgsStatic`, `pkgsMusl`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux` variants on nixos x86_64. Built reverse dependencies `rabbitmq-server`, `rsnapshot`, `glusterfs`, `rrsync`, `ecryptfs`.

Reviewed-by: risicle <risicle@users.noreply.github.com>
