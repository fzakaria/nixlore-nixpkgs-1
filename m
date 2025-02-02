From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: patch /usr/bin/true in tests
Date: Sun, 02 Feb 2025 19:34:37 +0000
Message-ID: <378903.rc1938561713@nixpkgs.nixlore.dev>
In-Reply-To: <378903.patch.4f680c2bf76e@nixpkgs.nixlore.dev>
References: <378903@nixpkgs.nixlore.dev> <378903.patch.4f680c2bf76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378903#discussion_r1938561713
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glog/package.nix b/pkgs/by-name/gl/glog/package.nix
> @@ -6,6 +6,7 @@
>    gflags,
>    gtest,
>    perl,
> +  coreutils,

```suggestion
  pkgsBuildHost,
```
