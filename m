From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] zfs: default disable zfs_dmu_offset_next_sync to avoid data corruption
Date: Mon, 27 Nov 2023 18:11:53 +0000
Message-ID: <270445.r1751069699@nixpkgs.nixlore.dev>
In-Reply-To: <270445@nixpkgs.nixlore.dev>
References: <270445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270445#pullrequestreview-1751069699
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran `nix-build -A zfsStable.passthru.tests -A zfsUnstable.passthru.tests`

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
