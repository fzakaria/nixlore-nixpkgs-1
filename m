From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Thu, 14 Nov 2024 16:05:24 +0000
Message-ID: <347776.rc1842490043@nixpkgs.nixlore.dev>
In-Reply-To: <347776.rc1842116949@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev> <347776.rc1842116949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#discussion_r1842490043
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -858,6 +858,8 @@
>  
>  - `qgis` and `qgis-ltr` are now built without `grass` by default. `grass` support can be enabled with `qgis.override { withGrass = true; }`.
>  
> +- `freecad` is now customizable package, which allows to call `customize` and save its configuration and modules in nix-way.

```suggestion
- `freecad` now supports addons and custom configuration in nix-way, which can be used by calling `freecad.customize`.
```
