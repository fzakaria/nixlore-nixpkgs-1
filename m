From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 12:11:03 +0000
Message-ID: <322388.rc1654690922@nixpkgs.nixlore.dev>
In-Reply-To: <322388.patch.8834c2f569bd@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.patch.8834c2f569bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1654690922
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -114,7 +126,7 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>      bintools = self.binutils-unwrapped;
>    };
>  
> -  cctools = self.cctools-llvm;
> +  cctools = self.cctools-port;

What's the motivation for this switch?
