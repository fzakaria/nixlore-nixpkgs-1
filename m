From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft for `testers.buildVariants`
Date: Sun, 18 Feb 2024 18:27:44 +0000
Message-ID: <289802.rc1493820967@nixpkgs.nixlore.dev>
In-Reply-To: <289802.patch.7d4cc387c432@nixpkgs.nixlore.dev>
References: <289802@nixpkgs.nixlore.dev> <289802.patch.7d4cc387c432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289802#discussion_r1493820967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -16,8 +16,21 @@
>  , libgit2-glib
>  , python3Packages
>  , gitstatus
> +, pkgs
>  }:
>  
> +let
> +  # TODO: move findVariants to pkgs.testers?

This TODO is not in scope for this PR, whose purpose is to fix the packages.
