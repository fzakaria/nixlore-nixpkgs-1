From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 18.2.4 -> 19.2.0
Date: Wed, 09 Oct 2024 15:27:49 +0000
Message-ID: <344993.rc1793734043@nixpkgs.nixlore.dev>
In-Reply-To: <344993.rc1791709782@nixpkgs.nixlore.dev>
References: <344993@nixpkgs.nixlore.dev> <344993.rc1791709782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344993#discussion_r1793734043
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -37,17 +41,22 @@
> [...]
> +, python311 # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
>  , rdkafka
>  , rocksdb
>  , snappy
> +, openssh
>  , sqlite
>  , utf8proc
> +, xfsprogs

- #347485
