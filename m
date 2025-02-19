From: "r17x" <r17x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komodo: init at 1.16.12
Date: Wed, 19 Feb 2025 20:57:34 +0000
Message-ID: <383475.rc1962363375@nixpkgs.nixlore.dev>
In-Reply-To: <383475.patch.41d9504fbf9d@nixpkgs.nixlore.dev>
References: <383475@nixpkgs.nixlore.dev> <383475.patch.41d9504fbf9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383475#discussion_r1962363375
X-GitHub-Login: r17x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komodo/package.nix b/pkgs/by-name/ko/komodo/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  # disable for check. document generation is fail
> +  # > error: doctest failed, to rerun pass `-p komodo_client --doc`
> +  doCheck = false;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "a tool to build and deploy software on many servers";

Thank you @nayeko
