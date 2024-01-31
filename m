From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 16.0.6 -> 17.0.6 on Linux
Date: Wed, 31 Jan 2024 18:46:47 +0000
Message-ID: <285333.rc1473310279@nixpkgs.nixlore.dev>
In-Reply-To: <285333.patch.f17bf25b4e44@nixpkgs.nixlore.dev>
References: <285333@nixpkgs.nixlore.dev> <285333.patch.f17bf25b4e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285333#discussion_r1473310279
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16628,7 +16628,7 @@ with pkgs;
>        /**/ if platform.isDarwin then 16
>        else if platform.isFreeBSD then 12
>        else if platform.isAndroid then 12
> -      else if platform.isLinux then 16
> +      else if platform.isLinux then 17
>        else if platform.isWasm then 16

wasi-sdk/wasilibc 21 should support LLVM 17 as they use it by default.

```suggestion
      else if platform.isWasm then 17
```
