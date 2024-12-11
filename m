From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cataclysm-dda:_0.G_=E2=86=92_0.H,_clean_up_buil?= =?utf-8?q?dInputs,_fix_curses_build?=
Date: Wed, 11 Dec 2024 17:13:55 +0000
Message-ID: <353372.rc1880593899@nixpkgs.nixlore.dev>
In-Reply-To: <353372.patch.cd321ca9a447@nixpkgs.nixlore.dev>
References: <353372@nixpkgs.nixlore.dev> <353372.patch.cd321ca9a447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353372#discussion_r1880593899
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix
> @@ -18,49 +17,21 @@ let
> [...]
> +    version = "0.H";
>  
>      src = fetchFromGitHub {
>        owner = "CleverRaven";
>        repo = "Cataclysm-DDA";
> -      rev = version;
> -      sha256 = "sha256-Hda0dVVHNeZ8MV5CaCbSpdOCG2iqQEEmXdh16vwIBXk=";
> +      rev = "${version}-RELEASE";

```suggestion
      tag = "${version}-RELEASE";
```
Recently introduced.
