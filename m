From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sticky-notes: init at 0.2.5
Date: Sat, 06 Jul 2024 09:44:36 +0000
Message-ID: <324949.rc1667339550@nixpkgs.nixlore.dev>
In-Reply-To: <324949.patch.f90841a70034@nixpkgs.nixlore.dev>
References: <324949@nixpkgs.nixlore.dev> <324949.patch.f90841a70034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324949#discussion_r1667339550
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/sticky-notes/package.nix b/pkgs/by-name/st/sticky-notes/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  ];
> +
> +  postFixup = ''
> +    sed -i "1 a imports.package._findEffectiveEntryPointName = () => 'com.vixalien.sticky';" $out/bin/.com.vixalien.sticky-wrapped
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple sticky notes app for GNOME";

```suggestion
    description = "Simple sticky notes app for GNOME";
```
