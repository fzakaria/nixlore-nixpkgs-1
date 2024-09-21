From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra: add findcrypt extension
Date: Sat, 21 Sep 2024 09:00:17 +0000
Message-ID: <343256.rc1769514144@nixpkgs.nixlore.dev>
In-Reply-To: <343256.patch.a8fe9a45aebc@nixpkgs.nixlore.dev>
References: <343256@nixpkgs.nixlore.dev> <343256.patch.a8fe9a45aebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343256#discussion_r1769514144
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions.nix b/pkgs/tools/security/ghidra/extensions.nix
> @@ -27,4 +27,6 @@ lib.makeScope newScope (self: {
>  
>    sleighdevtools = self.callPackage ./extensions/sleighdevtools { inherit ghidra; };
>  
> +  findcrypt = self.callPackage ./extensions/findcrypt { };

We're keeping the extension sorted alphabetically so please move yours up
