From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Tue, 16 Apr 2024 16:13:46 +0000
Message-ID: <303912.rc1567633584@nixpkgs.nixlore.dev>
In-Reply-To: <303912.patch.cc20f5549c89@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev> <303912.patch.cc20f5549c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#discussion_r1567633584
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atools/package.nix b/pkgs/by-name/at/atools/package.nix
> @@ -0,0 +1,47 @@
> +{ fetchFromGitHub
> +, pkg-config
> +, stdenv
> +, lib
> +# Package dependencies
> +, libsForQt5

```suggestion
, qt5
```
this works too, and it's shorter and it's the way going forward with qt6
