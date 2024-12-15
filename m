From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: 20.11.0 -> 20.11.1
Date: Sun, 15 Dec 2024 18:29:40 +0000
Message-ID: <362742.rc1885800181@nixpkgs.nixlore.dev>
In-Reply-To: <362742.rc1874819282@nixpkgs.nixlore.dev>
References: <362742@nixpkgs.nixlore.dev> <362742.rc1874819282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362742#discussion_r1885800181
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
> @@ -40,20 +40,20 @@
> [...]
> +    hash = "sha256-d4KldPii8W1HcfnMSD8Fn+IGO/a3r8747APPjRCnbe8=";
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;
>      outputHashes = {
> -      "openxr-0.19.0" = "sha256-bnMSjJh+zjLw4Pdxr7LLm6qYAJOK7hz5xORKZ2pVcGw=";
> +      "openxr-0.18.0" = "sha256-v8sY9PROrqzkpuq3laIn2hPaX+DY7Fbca6i/Xiacd1g=";

Explicitly done so upstream: https://github.com/alvr-org/ALVR/commit/0fee299261464135f36a4bc40e30de2516310f0a
