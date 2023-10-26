From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tomb: 2.9 -> 2.10
Date: Thu, 26 Oct 2023 18:05:06 +0000
Message-ID: <261750.rc1373547881@nixpkgs.nixlore.dev>
In-Reply-To: <261750.patch.db4c847f8697@nixpkgs.nixlore.dev>
References: <261750@nixpkgs.nixlore.dev> <261750.patch.db4c847f8697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261750#discussion_r1373547881
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
> @@ -1,29 +1,42 @@
> [...]
> +, libargon2
> +, lsof
>  , util-linux
>  , e2fsprogs
> -, sudo
> +, testers
> +, nix-update-script
> +, sudoPath ? "/run/wrappers/bin/sudo"

A problem with this approach is that it does not work outside of nixos.
