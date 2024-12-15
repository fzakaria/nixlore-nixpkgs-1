From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: 20.11.0 -> 20.11.1
Date: Sun, 15 Dec 2024 21:05:47 +0000
Message-ID: <362742.rc1885863152@nixpkgs.nixlore.dev>
In-Reply-To: <362742.patch.67ac470441d3@nixpkgs.nixlore.dev>
References: <362742@nixpkgs.nixlore.dev> <362742.patch.67ac470441d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362742#discussion_r1885863152
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
> @@ -40,20 +40,20 @@
> [...]
>    cargoLock = {
>      lockFile = ./Cargo.lock;
>      outputHashes = {
> -      "openxr-0.19.0" = "sha256-bnMSjJh+zjLw4Pdxr7LLm6qYAJOK7hz5xORKZ2pVcGw=";
> +      "openxr-0.18.0" = "sha256-v8sY9PROrqzkpuq3laIn2hPaX+DY7Fbca6i/Xiacd1g=";
>        "settings-schema-0.2.0" = "sha256-luEdAKDTq76dMeo5kA+QDTHpRMFUg3n0qvyQ7DkId0k=";
>      };
>    };

Please use `fetchCargoVendor` to avoid vendoring the lock file.
