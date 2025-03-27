From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ioitiki/code-cursor 45- > 47
Date: Thu, 27 Mar 2025 04:36:08 +0000
Message-ID: <393606.rc2015622530@nixpkgs.nixlore.dev>
In-Reply-To: <393606.patch.da0b5ee9a78e@nixpkgs.nixlore.dev>
References: <393606@nixpkgs.nixlore.dev> <393606.patch.da0b5ee9a78e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393606#discussion_r2015622530
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -9,26 +9,26 @@
>  }:
>  let
>    pname = "cursor";
> -  version = "0.45.14";
> +  version = "0.47.9";

Not true for the Darwin files which are still at 0.47.8

We need Cursor to update all to the same version.
