From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitui: refactor, add `passthru.updateScript`, 0.26.3 -> 0.27.0
Date: Wed, 15 Jan 2025 07:32:39 +0000
Message-ID: <373583.rc1916060825@nixpkgs.nixlore.dev>
In-Reply-To: <373583.patch.caad529065c4@nixpkgs.nixlore.dev>
References: <373583@nixpkgs.nixlore.dev> <373583.patch.caad529065c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373583#discussion_r1916060825
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitui/package.nix b/pkgs/by-name/gi/gitui/package.nix
> @@ -8,20 +8,23 @@
> [...]
> -    hash = "sha256-j3y+KjC+o9p2omf4bN8+XevwU7WqiaQ0sfPqHySD2ik=";
> +    hash = "sha256-jKJ1XnF6S7clyFGN2o3bHnYpC4ckl/lNXscmf6GRLbI=";
>    };
>  
> -  cargoHash = "sha256-vVEo0kSghOQsH3T6ZTAzN7gIUku0n7rDbKwNmOM9GZc=";
> +  cargoHash = "sha256-T00TqxR2EWnDkZo3MUQhiG0oAUf1PgpkUMZLt7f4FH0=";
>  
>    nativeBuildInputs = [ pkg-config ];

It compiles successfully with `cmake` added to the `nativeBuildInputs`, which you had included in your previous diff.
