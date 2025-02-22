From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Sat, 22 Feb 2025 12:51:14 +0000
Message-ID: <382594.rc1966510594@nixpkgs.nixlore.dev>
In-Reply-To: <382594.patch.421c26da8cdf@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev> <382594.patch.421c26da8cdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1966510594
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-python.nix
> @@ -1,36 +1,63 @@
>  {
> +  lib,
>    buildGoModule,
> +  callPackage,
>    pulumi,

Are lib and callPackage used? Maybe run deadnix on the files once.

(I'm still on the first commit, maybe they are used later and just landed in the wrong commit?)
