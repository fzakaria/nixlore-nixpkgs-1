From: "Astavie" <Astavie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: pin llvmPackages_18
Date: Tue, 18 Jun 2024 07:08:35 +0000
Message-ID: <319989.rc1643940551@nixpkgs.nixlore.dev>
In-Reply-To: <319989.rc1643726367@nixpkgs.nixlore.dev>
References: <319989@nixpkgs.nixlore.dev> <319989.rc1643726367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319989#discussion_r1643940551
X-GitHub-Login: Astavie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
> @@ -1,6 +1,6 @@
>  { lib
>  , fetchFromGitHub
> -, llvmPackages_13
> +, llvmPackages_18

llvmPackages is still at version 17 though, while this PR wants to change it to version 18. do you mean we should specify the version inside `top-level/all-packages.nix`?
