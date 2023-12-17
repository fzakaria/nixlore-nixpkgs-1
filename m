From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sun, 17 Dec 2023 15:51:34 +0000
Message-ID: <273807.rc1429196485@nixpkgs.nixlore.dev>
In-Reply-To: <273807.patch.fe2a639aa74b@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.patch.fe2a639aa74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1429196485
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -1,65 +1,119 @@
> [...]
>      repo = "heimdal";
> -    rev = "heimdal-${version}";
> -    sha256 = "sha256-iXOaar1S3y0xHdL0S+vS0uxoFQjy43kABxqE+KEhxjU=";
> +    rev = "3253c49544eacb33d5ad2f6f919b0696e5aab794";
> +    hash = "sha256-uljzQBzXrZCZjcIWfioqHN8YsbUUNy14Vo+A3vZIXzM=";
>    };
>  
>    outputs = [ "out" "dev" "man" "info" ];

There are a lot of libraries, does this work?

```suggestion
  outputs = [ "out" "lib" "dev" "man" "info" ];
```
