From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle firmware glob patterns
Date: Sun, 03 Dec 2023 19:00:28 +0000
Message-ID: <264052.rc1413183295@nixpkgs.nixlore.dev>
In-Reply-To: <264052.rc1413182523@nixpkgs.nixlore.dev>
References: <264052@nixpkgs.nixlore.dev> <264052.rc1413182523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264052#discussion_r1413183295
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -66,8 +66,8 @@ for module in $rootModules; do
>      fi
>  done
>  
> -mkdir -p $out/lib/firmware

For reference, this is the error I get:
```
Error: failed to get symlink metadata for "/nix/store/85adj5c0zgrn6mi8qs8i3mxvmsipkid4-linux-armv6l-unknown-linux-gnueabihf-6.1.21-1.20230405-modules-shrunk/lib/firmware"

Caused by:
    No such file or directory (os error 2)

Location:
    src/main.rs:176:22
```
