From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: add patches for GCC 14 and Boost 1.86
Date: Thu, 02 Jan 2025 17:40:43 +0000
Message-ID: <370304.rc1901111390@nixpkgs.nixlore.dev>
In-Reply-To: <370304.patch.047670d13853@nixpkgs.nixlore.dev>
References: <370304@nixpkgs.nixlore.dev> <370304.patch.047670d13853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370304#discussion_r1901111390
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -358,6 +358,26 @@ rec {
>          stripLen = 1;
>          extraPrefix = "src/s3select/";
>        })
> +
> +      (fetchpatch2 {

I've written a lot of code like this, and I've never used `fetchpatch2` nor have I added this `full_index=1` query param.

Could you teach me the benefits of this way?
