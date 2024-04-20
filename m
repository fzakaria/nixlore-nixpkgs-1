From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: split release-checks into a separate job
Date: Sat, 20 Apr 2024 20:42:32 +0000
Message-ID: <304730.rc1573396367@nixpkgs.nixlore.dev>
In-Reply-To: <304730.patch.9cdada6d5c14@nixpkgs.nixlore.dev>
References: <304730@nixpkgs.nixlore.dev> <304730.patch.9cdada6d5c14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304730#discussion_r1573396367
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-small.nix b/nixos/release-small.nix
> @@ -103,6 +103,7 @@ in rec {
>        [
>          "nixos.channel"
>          "nixpkgs.tarball"
> +        "nixpkgs.release-checks"

That job does not exist on `release-small.nix`.
