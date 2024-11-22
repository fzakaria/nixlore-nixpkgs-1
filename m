From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ls: init at 0.4.0
Date: Fri, 22 Nov 2024 14:15:17 +0000
Message-ID: <351508.rc1853980736@nixpkgs.nixlore.dev>
In-Reply-To: <351508.patch.f8d40e267717@nixpkgs.nixlore.dev>
References: <351508@nixpkgs.nixlore.dev> <351508.patch.f8d40e267717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351508#discussion_r1853980736
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ls/package.nix b/pkgs/by-name/ri/rime-ls/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "librime-sys-0.1.0" = "sha256-zJShR0uaKH42RYjTfrBFLM19Jaz2r/4rNn9QIumwTfA=";
> +    };
> +  };

Please check whether you can use the new fetcher (to avoid copying Cargo.lock here)

#349360
