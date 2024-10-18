From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: add wasm extension
Date: Fri, 18 Oct 2024 23:38:55 +0000
Message-ID: <349645.rc1807102499@nixpkgs.nixlore.dev>
In-Reply-To: <349645.rc1807072937@nixpkgs.nixlore.dev>
References: <349645@nixpkgs.nixlore.dev> <349645.rc1807072937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349645#discussion_r1807102499
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions.nix b/pkgs/tools/security/ghidra/extensions.nix
> @@ -29,4 +29,6 @@ lib.makeScope newScope (self: {
>  
>    sleighdevtools = self.callPackage ./extensions/sleighdevtools { inherit ghidra; };
>  
> +  wasm = self.callPackage ./extensions/wasm { inherit ghidra; };
> +

Previous file had trailing newline, so I left it in.
