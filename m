From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-powerlevel10k: add upstream patch to compile with gcc14
Date: Sun, 22 Dec 2024 08:25:06 +0000
Message-ID: <366575.rc1894838652@nixpkgs.nixlore.dev>
In-Reply-To: <366575.patch.26964e0655ef@nixpkgs.nixlore.dev>
References: <366575@nixpkgs.nixlore.dev> <366575.patch.26964e0655ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366575#discussion_r1894838652
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
> @@ -19,6 +20,16 @@ let
>        rev = "refs/tags/v${version}";
>        hash = "sha256-mVfB3HWjvk4X8bmLEC/U8SKBRytTh/gjjuReqzN5qTk=";
>      };
> +
> +    patches = (oldAtttrs.patches or [ ]) ++ [

Nit: these parentheses aren't needed, but I suspect they're better for readability anyway.
