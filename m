From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [24.05] linux_xanmod, linux_xanmod_latest: 2024-10-04
Date: Tue, 08 Oct 2024 06:42:54 +0000
Message-ID: <347237.rc1791286700@nixpkgs.nixlore.dev>
In-Reply-To: <347237.patch.1ce58049ea59@nixpkgs.nixlore.dev>
References: <347237@nixpkgs.nixlore.dev> <347237.patch.1ce58049ea59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347237#discussion_r1791286700
X-GitHub-Login: Shawn8901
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

That sounds wrong here.
Quite sure we don't want to update lts to main.

Also if I recall correctly I forgot to Backport the last bump. I can create a fixed version for both of you like
