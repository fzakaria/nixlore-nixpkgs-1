From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-for-go: init at `unstable-2023-09-06`
Date: Tue, 09 Jan 2024 12:52:14 +0000
Message-ID: <279800.rc1446056101@nixpkgs.nixlore.dev>
In-Reply-To: <279800.patch.8f6f6b4eac40@nixpkgs.nixlore.dev>
References: <279800@nixpkgs.nixlore.dev> <279800.patch.8f6f6b4eac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279800#discussion_r1446056101
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-for-go/package.nix b/pkgs/by-name/c-/c-for-go/package.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +let
> +  pname = "c-for-go";
> +  version = "unstable-2023-09-06";
> +in
> +buildGoModule {
> +  inherit pname version;

```suggestion

buildGoModule rec {
  pname = "c-for-go";
  version = "unstable-2023-09-06";
```
