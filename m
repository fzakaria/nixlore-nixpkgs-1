From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-plus-icons: init at unstable-2023-11-30
Date: Thu, 30 Nov 2023 20:15:41 +0000
Message-ID: <271268.rc1411213984@nixpkgs.nixlore.dev>
In-Reply-To: <271268.r1758367955@nixpkgs.nixlore.dev>
References: <271268@nixpkgs.nixlore.dev> <271268.r1758367955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271268#discussion_r1411213984
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-plus-icons/default.nix b/pkgs/data/icons/gruvbox-plus-icons/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenvNoCC, fetchFromGitHub }:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "gruvbox-plus-icons";
> +  version = "2023-11-30";

```suggestion
  version = "unstable-2023-11-30";
```
