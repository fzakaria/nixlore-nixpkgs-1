From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.0-rc.4
Date: Wed, 30 Apr 2025 15:52:42 +0000
Message-ID: <403093.rc2068974808@nixpkgs.nixlore.dev>
In-Reply-To: <403093@nixpkgs.nixlore.dev>
References: <403093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403093#discussion_r2068974808
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11810,6 +11810,7 @@ with pkgs;
>    etcd = etcd_3_5;
>    etcd_3_4 = callPackage ../servers/etcd/3.4.nix { };
>    etcd_3_5 = callPackage ../servers/etcd/3.5 { };
> +  etcd_3_6 = callPackage ../servers/etcd/3_6 { };

In nixpkgs, version directories should use "_" instead of ".". I'll make another PR normalizing name format after etcd current PRs are merged.
