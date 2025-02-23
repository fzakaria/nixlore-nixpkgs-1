From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Sun, 23 Feb 2025 16:40:52 +0000
Message-ID: <382594.rc1966831407@nixpkgs.nixlore.dev>
In-Reply-To: <382594.rc1966510594@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev> <382594.rc1966510594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1966831407
X-GitHub-Login: tie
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

Fixed with force push.
