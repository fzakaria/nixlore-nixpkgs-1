From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: fix passhthru test
Date: Sun, 08 Dec 2024 15:46:03 +0000
Message-ID: <363239.rc1874931216@nixpkgs.nixlore.dev>
In-Reply-To: <363239.patch.3e1e93790497@nixpkgs.nixlore.dev>
References: <363239@nixpkgs.nixlore.dev> <363239.patch.3e1e93790497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363239#discussion_r1874931216
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
> @@ -81,7 +81,7 @@ let
>          terraform {
>            required_providers {
>              random = {
> -              source  = "registry.terraform.io/hashicorp/random"
> +              source  = "registry.opentofu.org/hashicorp/random"

```suggestion
              source  = "hashicorp/random"
```
