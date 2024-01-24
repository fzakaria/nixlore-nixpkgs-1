From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Wed, 24 Jan 2024 14:25:39 +0000
Message-ID: <281858.rc1464991893@nixpkgs.nixlore.dev>
In-Reply-To: <281858.rc1464941411@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev> <281858.rc1464941411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#discussion_r1464991893
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -166,7 +169,73 @@ let
> 
>    # Watch out for python <> boost compatibility
>    python = python310.override {

Ceph 19 will address this, with Python 3.13 support:

* https://github.com/ceph/ceph/commit/27c05edc8ef6f4b37dc5f0b38f8baff9364117d6
  * https://tracker.ceph.com/issues/62428
