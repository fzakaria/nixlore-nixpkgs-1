From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 09:00:44 +0000
Message-ID: <324127.rc1692739473@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692739473
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,316 @@
> [...]
> +    runCommand "immich-geodata"
> +      {
> +        outputHash = "sha256-imqSfzXaEMNo9T9tZr80sr/89n19kiFc8qwidFzRUaY=";
> +        outputHashMode = "recursive";
> +        nativeBuildInputs = [ cacert ];
> +
> +        meta.license = lib.licenses.cc-by-40;
> +      }

I think I'd prefer the use of fetchers here.
