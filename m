From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llef: unstable-2023-10-18 -> 1.1.0
Date: Sat, 13 Apr 2024 10:20:34 +0000
Message-ID: <303800.rc1563934500@nixpkgs.nixlore.dev>
In-Reply-To: <303800.patch.af924bbaad1a@nixpkgs.nixlore.dev>
References: <303800@nixpkgs.nixlore.dev> <303800.patch.af924bbaad1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303800#discussion_r1563934500
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb-plugins/llef.nix b/pkgs/development/compilers/llvm/common/lldb-plugins/llef.nix
> @@ -7,13 +7,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "llef";
> -  version = "unstable-2023-10-18";
> +  version = "unstable-2024-04-11";

```suggestion
  version = "0-unstable-2024-04-11";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
