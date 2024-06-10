From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-fcitx5: init at 2022-10-05
Date: Mon, 10 Jun 2024 18:37:20 +0000
Message-ID: <278312.rc1633681418@nixpkgs.nixlore.dev>
In-Reply-To: <278312.patch.dfa880f77f7d@nixpkgs.nixlore.dev>
References: <278312@nixpkgs.nixlore.dev> <278312.patch.dfa880f77f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278312#discussion_r1633681418
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "catppuccin-fcitx5";
> +  version = "2022-10-05";

```suggestion
  version = "0-unstable-2022-10-05";
```
