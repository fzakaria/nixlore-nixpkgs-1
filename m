From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 1.9.0 -> 1.9.1, build from source
Date: Thu, 31 Oct 2024 13:12:17 +0000
Message-ID: <352329.rc1824432857@nixpkgs.nixlore.dev>
In-Reply-To: <352329.patch.973542f89a32@nixpkgs.nixlore.dev>
References: <352329@nixpkgs.nixlore.dev> <352329.patch.973542f89a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352329#discussion_r1824432857
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
> @@ -1,59 +1,63 @@
> [...]
> +    owner = "firecracker-microvm";
> +    repo = "firecracker";
> +    rev = "v${version}";
> +    hash = "sha256-NgT06Xfb6j+d5EcqFjQeaiY08uJJjmrddzdwSoqpKbQ=";
>    };
>  
> -  dontConfigure = true;
> +  cargoLock.lockFile = "${src}/Cargo.lock";

No input from derivation, please upload Cargo.lock
