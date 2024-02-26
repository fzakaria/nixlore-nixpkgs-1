From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkiwix: 12.1.1 -> 13.1.0
Date: Mon, 26 Feb 2024 10:02:03 +0000
Message-ID: <291500.rc1502335974@nixpkgs.nixlore.dev>
In-Reply-To: <291500.patch.04abc6788bf4@nixpkgs.nixlore.dev>
References: <291500@nixpkgs.nixlore.dev> <291500.patch.04abc6788bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291500#discussion_r1502335974
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiwix/default.nix b/pkgs/applications/misc/kiwix/default.nix
> @@ -9,15 +9,15 @@
>  , aria2
>  }:
>  
> -mkDerivation rec {
> +mkDerivation {
>    pname = "kiwix";
> -  version = "2.3.1";
> +  version = "unstable-2024-02-20";

```suggestion
  version = "2.3.1-unstable-2024-02-20";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
