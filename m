From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.0-rc.4
Date: Wed, 30 Apr 2025 15:53:20 +0000
Message-ID: <403093.rc2068976735@nixpkgs.nixlore.dev>
In-Reply-To: <403093@nixpkgs.nixlore.dev>
References: <403093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403093#discussion_r2068976735
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_6/default.nix b/pkgs/servers/etcd/3_6/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  fetchFromGitHub,
> +  symlinkJoin,
> +  nixosTests,
> +  k3s,
> +}:
> +
> +let
> +  version = "3.6.0-rc.4";

This is a pre-release version. But this will automatically update fine once the release version lands. So what we are doing here is scaffolding and testing [package & update script] for it.
