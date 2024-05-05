From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Radicle-cli: 0.6.1 -> 1.0.0-rc8
Date: Sun, 05 May 2024 14:33:07 +0000
Message-ID: <301511.rc1590329063@nixpkgs.nixlore.dev>
In-Reply-To: <301511.patch.ab327ff3a122@nixpkgs.nixlore.dev>
References: <301511@nixpkgs.nixlore.dev> <301511.patch.ab327ff3a122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301511#discussion_r1590329063
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -18,28 +18,15 @@
> [...]
> -    };
> -  };
> -
> -  # Otherwise, there are errors due to the `abigen` macro from `ethers`.
> -  auditable = false;
> +  cargoSha256 = "sha256-Ej9cxuHxiQDwCXOwcIyfCau9Thhz+hf3IevN6F4rDjM=";
>  
>    nativeBuildInputs = [

Did you verify that all `nativeBuildInputs` are still required? I believe that this will build fine without CMake, see #309050.
