From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: simplify `mkPackage` helper
Date: Thu, 11 Jul 2024 15:25:18 +0000
Message-ID: <326138.rc1674221133@nixpkgs.nixlore.dev>
In-Reply-To: <326138.rc1672450016@nixpkgs.nixlore.dev>
References: <326138@nixpkgs.nixlore.dev> <326138.rc1672450016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326138#discussion_r1674221133
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -38,17 +38,10 @@ let
>        version ? null,
>      }@args:
>      let
> -      args' = {

Yes I did.  As mentioned in the PR description, I confirmed with `nixpkgs-review` that this did not change anything in the LLVM derivations (as evaluated), nor in any drv using LLVM
