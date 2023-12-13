From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Wed, 13 Dec 2023 00:15:23 +0000
Message-ID: <270537.rc1424705055@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1421847207@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1421847207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1424705055
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +159,131 @@ in
> [...]
> +  packagesFromDirectory =
> +    # Options.
> +    {
> +      # `pkgs.callPackage`
> +      #
> +      # Type:
> +      #   (Path | AttrSet -> a) -> AttrSet -> a
> +      callPackage

Yes, an ergonomic variant of makeScope is good. I'll try to elaborate later.
