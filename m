From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitget: init at 0.0.2
Date: Mon, 14 Apr 2025 15:24:57 +0000
Message-ID: <398168.rc2042390281@nixpkgs.nixlore.dev>
In-Reply-To: <398168.patch.65405354df65@nixpkgs.nixlore.dev>
References: <398168@nixpkgs.nixlore.dev> <398168.patch.65405354df65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398168#discussion_r2042390281
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitget/package.nix b/pkgs/by-name/ki/kitget/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "kitget";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-qVbNyEF95kzWqXNEBdPRp3s6+tp0/j/eNBcweZUUn8o=";
> +  };
> +
> +  # the project does not implement rust unit testing
> +  doCheck = false;
> +  cargoHash = "sha256-RT2sl5p3d4FixtkpuUDLeMmFLN7kceoR3GCD5DW91mY=";

don't these hashes need to be updated?
