From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 15:05:58 +0000
Message-ID: <324127.rc1713005079@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1712991167@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1712991167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713005079
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,318 @@
> [...]
> +      inherit (meta)
> +        description
> +        homepage
> +        license
> +        maintainers
> +        platforms
> +        ;
> +      mainProgram = "machine-learning";

I do not see how more files would make it more readable. Now instead of jumping to definitions in just one file, you need to keep track of several files. Also this would be quite annoying to do as some intermediate derivations are shared between e.g. cli and server.
