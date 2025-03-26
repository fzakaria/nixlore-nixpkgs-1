From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bustle: 0.10.0 -> 0.11.0
Date: Wed, 26 Mar 2025 18:26:35 +0000
Message-ID: <393338.rc2014784476@nixpkgs.nixlore.dev>
In-Reply-To: <393338.patch.b7997756379d@nixpkgs.nixlore.dev>
References: <393338@nixpkgs.nixlore.dev> <393338.patch.b7997756379d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393338#discussion_r2014784476
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bustle/package.nix b/pkgs/by-name/bu/bustle/package.nix
> @@ -71,6 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
>        aleksana
>      ];

Can we please add the gnome-circle team as maintainers?

```suggestion
    ] ++ lib.teams.gnome-circle.members;
```
