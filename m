From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [24.05] linux_xanmod, linux_xanmod_latest: 2024-10-04
Date: Wed, 09 Oct 2024 01:39:38 +0000
Message-ID: <347237.rc1792679433@nixpkgs.nixlore.dev>
In-Reply-To: <347237.rc1791286700@nixpkgs.nixlore.dev>
References: <347237@nixpkgs.nixlore.dev> <347237.rc1791286700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347237#discussion_r1792679433
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -6,8 +6,8 @@ let
>    # NOTE: When updating these, please also take a look at the changes done to
>    # kernel config in the xanmod version commit
>    ltsVariant = {
> -    version = "6.6.51";
> -    hash = "sha256-dNUTePfL6cAA0EmEG/D36dNJUobDRBHR5+BYrLIYot4=";
> +    version = "6.11.2";
> +    hash = "sha256-4BXPZs8lp/O/JGWFIO/J1HyOjByaqWQ9O6/jx76TIDs=";

Indeed, I messed up the cherry-pick.

Thanks a bunch for catching my mistake, I really appreciate it!
