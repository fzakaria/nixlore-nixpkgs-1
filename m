From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tdf: unstable-2024-10-09 -> 0.2.0
Date: Tue, 10 Dec 2024 04:52:58 +0000
Message-ID: <361832.rc1877304206@nixpkgs.nixlore.dev>
In-Reply-To: <361832.patch.fea4c740392a@nixpkgs.nixlore.dev>
References: <361832@nixpkgs.nixlore.dev> <361832.patch.fea4c740392a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361832#discussion_r1877304206
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdf/Cargo.lock b/pkgs/by-name/td/tdf/Cargo.lock

We should be using [fetchCargoVendor](https://nixos.org/manual/nixpkgs/unstable/#importing-a-cargo.lock-file) now instead of having the entire Cargo.lock in-tree
