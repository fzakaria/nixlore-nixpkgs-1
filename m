From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: update outdated version string
Date: Thu, 22 Feb 2024 06:25:14 +0000
Message-ID: <290574.rc1498708807@nixpkgs.nixlore.dev>
In-Reply-To: <290574.patch.4ed2297e2f2f@nixpkgs.nixlore.dev>
References: <290574@nixpkgs.nixlore.dev> <290574.patch.4ed2297e2f2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290574#discussion_r1498708807
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -17,7 +17,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "libfive";
> -  version = "unstable-2023-06-07";
> +  version = "unstable-2024-02-14";

```suggestion
  version = "0-unstable-2024-02-14";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
