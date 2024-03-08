From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Fri, 08 Mar 2024 23:18:29 +0000
Message-ID: <292043.rc1518404215@nixpkgs.nixlore.dev>
In-Reply-To: <292043.patch.a605e4153824@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev> <292043.patch.a605e4153824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#discussion_r1518404215
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -779,7 +756,7 @@ in
>          in
>          self.overrideCC stdenvNoCF (self.llvmPackages.clangNoCompilerRtWithLibc.override {
>            inherit (self.llvmPackages) libcxx;
> -          extraPackages = [ self.llvmPackages.libcxxabi ];
> +          extraPackages = [ ];

```suggestion
```
