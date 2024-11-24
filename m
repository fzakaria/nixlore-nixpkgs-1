From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Sun, 24 Nov 2024 03:46:40 +0000
Message-ID: <331011.rc1855345269@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1855145978@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1855145978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1855345269
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/bintools.nix b/pkgs/development/compilers/zig/bintools.nix
> @@ -0,0 +1,34 @@
> [...]
> +      inherit targetPrefix;
> +    };
> +
> +    inherit zig;
> +  }
> +  ''
> +    mkdir -p $out/bin
> +    for tool in ar objcopy; do

Done
