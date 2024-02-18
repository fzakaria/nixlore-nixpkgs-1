From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Sun, 18 Feb 2024 07:14:01 +0000
Message-ID: <286672.rc1493631383@nixpkgs.nixlore.dev>
In-Reply-To: <286672.patch.af8b50822376@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev> <286672.patch.af8b50822376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#discussion_r1493631383
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -241,6 +241,20 @@ in {
> [...]
> +    rememberLastChoice = mkOption {
> +      default = false;
> +
> +      type = types.bool;
> +
> +      description = lib.mdDoc ''
> +        Remembers the last chosen systemd-boot entry. For example, given entries A and B. If B is
> +	is selected, next boot B will automatically be highlighted instead of the latest generation.

This should all be of consistent indentation so that it maintains proper formatting in the NixOS manual.
