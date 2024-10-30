From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ravedude: add darwin support
Date: Wed, 30 Oct 2024 18:30:26 +0000
Message-ID: <341988.rc1823187040@nixpkgs.nixlore.dev>
In-Reply-To: <341988.patch.ee8e2d9ac51c@nixpkgs.nixlore.dev>
References: <341988@nixpkgs.nixlore.dev> <341988.patch.ee8e2d9ac51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341988#discussion_r1823187040
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
> @@ -8,6 +8,8 @@
>  , nix-update-script
>  , testers
>  , ravedude
> +, stdenv
> +, darwin

As far as I can tell, it should be possible to use `IOKit` here:

```suggestion
, IOKit
```
