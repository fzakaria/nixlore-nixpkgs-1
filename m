From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-fluent: init at 0.4.0-unstable-2024-03-30
Date: Thu, 25 Apr 2024 13:36:54 +0000
Message-ID: <306534.rc1579486741@nixpkgs.nixlore.dev>
In-Reply-To: <306534.patch.df8f8331a73e@nixpkgs.nixlore.dev>
References: <306534@nixpkgs.nixlore.dev> <306534.patch.df8f8331a73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306534#discussion_r1579486741
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-fluent/package.nix b/pkgs/by-name/fc/fcitx5-fluent/package.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation {
```
