From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-rpc-server: init at 1.136.3
Date: Thu, 28 Mar 2024 21:53:39 +0000
Message-ID: <299844.rc1543767348@nixpkgs.nixlore.dev>
In-Reply-To: <299844.patch.e9a83b6e25e8@nixpkgs.nixlore.dev>
References: <299844@nixpkgs.nixlore.dev> <299844.patch.e9a83b6e25e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299844#discussion_r1543767348
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltachat-rpc-server/package.nix b/pkgs/by-name/de/deltachat-rpc-server/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  ];
> +
> +  cargoBuildFlags = [ "--package" "deltachat-rpc-server" ];
> +
> +  doCheck = false;
> +
> +  meta = libdeltachat.meta // {
> +    description = "Delta Chat RPC server";

If possible this shouldn't be the package name.
