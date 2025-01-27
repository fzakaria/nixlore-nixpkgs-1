From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Mon, 27 Jan 2025 06:09:04 +0000
Message-ID: <331011.rc1930022995@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1929377135@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1929377135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1930022995
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  mkPackage =
> +    {
> +      version,
> +      hash,
> +      llvmPackages,
> +    }@args:
> +    darwin.apple_sdk_11_0.callPackage ./generic.nix args;

Done.
