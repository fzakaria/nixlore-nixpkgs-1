From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Wed, 12 Jun 2024 11:48:27 +0000
Message-ID: <315176.rc1636322690@nixpkgs.nixlore.dev>
In-Reply-To: <315176.patch.ae7c4ca17ff8@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.patch.ae7c4ca17ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1636322690
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libcxxrt.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libcxxrt.nix
> @@ -8,4 +8,6 @@ mkDerivation {
>    pname = "libcxxrt";
>    path = "lib/libcxxrt";
>    extraPaths = [ "contrib/libcxxrt" ];
> +  noLibcxx = true;

```suggestion
  outputs = [ "out" "dev" "debug" ];
  noLibcxx = true;
```
