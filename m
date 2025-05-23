From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: add udevCheckHook
Date: Fri, 23 May 2025 13:23:48 +0000
Message-ID: <409564.rc2104583301@nixpkgs.nixlore.dev>
In-Reply-To: <409564.rc2104496716@nixpkgs.nixlore.dev>
References: <409564@nixpkgs.nixlore.dev> <409564.rc2104496716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409564#discussion_r2104583301
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -143,6 +144,7 @@ let
>          [
>            autoreconfHook269
>            nukeReferences
> +          udevCheckHook

good call, done
