From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.18.2 -> 0.20.2
Date: Wed, 27 Nov 2024 19:05:46 +0000
Message-ID: <358093.rc1861138476@nixpkgs.nixlore.dev>
In-Reply-To: <358093.patch.f9ae4a59aa90@nixpkgs.nixlore.dev>
References: <358093@nixpkgs.nixlore.dev> <358093.patch.f9ae4a59aa90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358093#discussion_r1861138476
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -22,19 +21,15 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-ZyjRe4M6RabSKhKCLa1ed1fsF6dkUt2a1c8C/1E48+M=";
> -  # the crate uses an old rust version (currently 1.76)
> -  # nixpkgs only works with the latest rust (currently 1.80)
> -  # so we patch this
> -  cargoPatches = [ ./rust-version.patch ];
> +  cargoHash = "sha256-CIPjJSoHUAF8tCU4NNclsIViu9hWwmsVYpjvySRqqfc=";

`if hostPlatform.isDarwin then "sha256-CIPjJSoHUAF8tCU4NNclsIViu9hWwmsVYpjvySRqqfc=" else "sha256-APo3AjKM3n/lS5QZg0VEW83RAZIm6T5/itADPQ4qSNs="`
