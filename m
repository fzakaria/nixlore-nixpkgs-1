From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-polaris: 8.5.5 -> 9.3.0
Date: Wed, 11 Sep 2024 19:54:44 +0000
Message-ID: <296588.rc1755500027@nixpkgs.nixlore.dev>
In-Reply-To: <296588.patch.fd0c3457f444@nixpkgs.nixlore.dev>
References: <296588@nixpkgs.nixlore.dev> <296588.patch.fd0c3457f444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296588#discussion_r1755500027
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kubernetes-polaris/default.nix b/pkgs/tools/security/kubernetes-polaris/default.nix
> @@ -1,17 +1,17 @@
> -{ lib, buildGoModule, fetchFromGitHub, installShellFiles, packr, ... }:
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles, ... }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
```
