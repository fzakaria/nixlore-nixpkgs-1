From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: Allow overriding dependencies
Date: Sun, 16 Jun 2024 19:28:33 +0000
Message-ID: <320261.rc1641962162@nixpkgs.nixlore.dev>
In-Reply-To: <320261.rc1641917014@nixpkgs.nixlore.dev>
References: <320261@nixpkgs.nixlore.dev> <320261.rc1641917014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320261#discussion_r1641962162
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
> @@ -17,6 +19,7 @@
>      then null
>      else pkgs.bintools
>  , darwin
> +, ... # Allows passthrough to packages via newScope.

I have modified the PR and updated the title and commit message accordingly. I have also gone to the trouble of removing anything which was not referenced in the default.nix.
