From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 21:55:13 +0000
Message-ID: <345171.rc1779805795@nixpkgs.nixlore.dev>
In-Reply-To: <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779805795
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -346,9 +347,10 @@ stdenv.mkDerivation (finalAttrs: {
>        pandoc
>        pkg-config
>      ]
> +    ++ lib.lists.optional (lib.strings.versionAtLeast version "4.18") python3.pkgs.setuptools

```suggestion
```
Since 4.17 will use 3.11 anyway.
