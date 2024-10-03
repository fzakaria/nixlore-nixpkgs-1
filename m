From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hexpatch: init at 1.9.3
Date: Thu, 03 Oct 2024 02:26:24 +0000
Message-ID: <346040.rc1785540922@nixpkgs.nixlore.dev>
In-Reply-To: <346040.r2344516715@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev> <346040.r2344516715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040#discussion_r1785540922
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexpatch/default.nix b/pkgs/tools/misc/hexpatch/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  cargoHash = "sha256-Bp6+y3ZmkAGxkcz4GJk9tBtglltNPhnGk4lLV9SgDks=";
> +
> +  nativeBuildInputs =
> +    [
> +      cmake
> +      python3
> +    ]
> +    ++ lib.optionals (stdenv.system == "x86_64-linux" || stdenv.system == "aarch64-linux") [ gcc ] # Linux

```suggestion
    ++ lib.optionals (stdenv.system == "x86_64-linux" || stdenv.system == "aarch64-linux") [ gcc ]
```
