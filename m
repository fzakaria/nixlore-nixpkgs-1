From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfga-cli: init at 0.4.0
Date: Wed, 08 May 2024 19:32:33 +0000
Message-ID: <310184.rc1594535219@nixpkgs.nixlore.dev>
In-Reply-To: <310184.patch.c3cec35bc5d6@nixpkgs.nixlore.dev>
References: <310184@nixpkgs.nixlore.dev> <310184.patch.c3cec35bc5d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310184#discussion_r1594535219
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfga-cli/package.nix b/pkgs/by-name/op/openfga-cli/package.nix
> @@ -0,0 +1,49 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +}:

```suggestion
{
  lib,
  buildGoModule,
  fetchFromGitHub,
  installShellFiles,
}:
```
Formatted as per RFC 0166. You can use the package `nixfmt-rfc-style` to automatically comply with the RFC in the future
