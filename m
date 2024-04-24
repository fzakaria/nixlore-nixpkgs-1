From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNOME 46 fixes
Date: Wed, 24 Apr 2024 08:51:34 +0000
Message-ID: <306469.rc1577533176@nixpkgs.nixlore.dev>
In-Reply-To: <306469.patch.c036e6cc9e93@nixpkgs.nixlore.dev>
References: <306469@nixpkgs.nixlore.dev> <306469.patch.c036e6cc9e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306469#discussion_r1577533176
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gpaste/default.nix b/pkgs/desktops/gnome/misc/gpaste/default.nix
> @@ -17,15 +17,13 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "Keruspe";
> -    repo = "GPaste";
> -    rev = "v${version}";
> -    sha256 = "sha256-MpoeLXGdLfas/E3x5ojJW5Dd3H8XZORtFaBHgRGJXxg=";
> +  src = fetchurl {
> +    url = "https://www.imagination-land.org/files/gpaste/GPaste-${finalAttrs.version}.tar.xz";
> +    sha256 = "sha256-yYLoHn3/2xlefBeErnydNfkvtJva8/9f9JHhfschBpQ=";

```suggestion
    hash = "sha256-yYLoHn3/2xlefBeErnydNfkvtJva8/9f9JHhfschBpQ=";
```
