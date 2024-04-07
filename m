From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiramisu: 2.0.20211107 -> 2.0-unstable-2023-03-29
Date: Sun, 07 Apr 2024 21:14:52 +0000
Message-ID: <302397.rc1555088057@nixpkgs.nixlore.dev>
In-Reply-To: <302397.patch.2b54af67e188@nixpkgs.nixlore.dev>
References: <302397@nixpkgs.nixlore.dev> <302397.patch.2b54af67e188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302397#discussion_r1555088057
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "tiramisu";
> -  version = "2.0.20211107";
> +  version = "unstable-2023-03-29";

```suggestion
  version = "2.0.20211107-unstable-2023-03-29";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
