From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Tue, 19 Mar 2024 14:10:14 +0000
Message-ID: <296284.rc1530449491@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1530302040@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1530302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1530449491
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/default.nix b/pkgs/development/compilers/llvm/git/default.nix
> @@ -17,15 +17,20 @@
>      else pkgs.bintools
>  , darwin
>  # LLVM release information; specify one of these but not both:
> -, gitRelease ? null
> +, gitRelease ? {
> +    version = "19.0.0-git";
> +    rev = "65058a8d732c3c41664a4dad1a1ae2a504d5c98e";
> +    rev-version = "unstable-2024-03-16";

Fixed
