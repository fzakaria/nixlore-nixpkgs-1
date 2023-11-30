From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-plus-icons: init at unstable-2023-11-30
Date: Thu, 30 Nov 2023 20:54:13 +0000
Message-ID: <271268.rc1411251054@nixpkgs.nixlore.dev>
In-Reply-To: <271268.patch.54992c003306@nixpkgs.nixlore.dev>
References: <271268@nixpkgs.nixlore.dev> <271268.patch.54992c003306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271268#discussion_r1411251054
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gruvbox-plus-icons/package.nix b/pkgs/by-name/gr/gruvbox-plus-icons/package.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenvNoCC, fetchFromGitHub }:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "gruvbox-plus-icons";
> +  version = "2023-11-30";

```suggestion
  version = "unstable-2023-11-30";
```
