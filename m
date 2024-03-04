From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-catppuccin: Init at 2022-10-05
Date: Mon, 04 Mar 2024 08:01:05 +0000
Message-ID: <267341.rc1510722869@nixpkgs.nixlore.dev>
In-Reply-To: <267341.patch.382c36a9b495@nixpkgs.nixlore.dev>
References: <267341@nixpkgs.nixlore.dev> <267341.patch.382c36a9b495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267341#discussion_r1510722869
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-catppuccin/package.nix b/pkgs/by-name/fc/fcitx5-catppuccin/package.nix
> @@ -0,0 +1,34 @@
> +{ stdenvNoCC
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "fcitx5-catppuccin";

```suggestion
  pname = "catppuccin-fcitx5";
```

The other catpuccin themes have first the name of the theme and than the type.
