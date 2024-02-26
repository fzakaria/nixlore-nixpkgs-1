From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtgreet: init at 2.0.1
Date: Mon, 26 Feb 2024 10:03:08 +0000
Message-ID: <291531.rc1502337346@nixpkgs.nixlore.dev>
In-Reply-To: <291531.patch.a14f14d4daff@nixpkgs.nixlore.dev>
References: <291531@nixpkgs.nixlore.dev> <291531.patch.a14f14d4daff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291531#discussion_r1502337346
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/greetd/qtgreet.nix b/pkgs/applications/display-managers/greetd/qtgreet.nix
> @@ -0,0 +1,62 @@
> +{ stdenv
> +, lib
> +, fetchFromGitLab
> +, pkg-config
> +, meson
> +, ninja
> +, qt6
> +, qt6Packages

```suggestion
, qtbase
, qttools
...
, dfl-utils
```
same for nativeBuildInputs/buildInputs
