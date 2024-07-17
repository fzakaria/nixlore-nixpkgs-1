From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poptracker: add XDG desktop file and format with nixfmt-rfc-style
Date: Wed, 17 Jul 2024 15:35:36 +0000
Message-ID: <326697.rc1681271750@nixpkgs.nixlore.dev>
In-Reply-To: <326697.patch.b3da0a15ad63@nixpkgs.nixlore.dev>
References: <326697@nixpkgs.nixlore.dev> <326697.patch.b3da0a15ad63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326697#discussion_r1681271750
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
> @@ -53,10 +57,32 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook preInstall
>      install -m555 -Dt $out/bin build/linux-x86_64/poptracker
>      install -m444 -Dt $out/share/${finalAttrs.pname} assets/*

```suggestion
    install -m444 -Dt $out/share/poptracker assets/*
```
This line as well
