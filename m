From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_46_=E2=86=92_47?=
Date: Tue, 08 Oct 2024 11:24:44 +0000
Message-ID: <333911.rc1791695556@nixpkgs.nixlore.dev>
In-Reply-To: <333911.patch.c0a9799ad117@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev> <333911.patch.c0a9799ad117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911#discussion_r1791695556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1575,6 +1575,8 @@ mapAliases {
>    transmission-qt = lib.warn (transmission3Warning {suffix = "-qt";}) transmission_3-qt; # Added 2024-06-10
>    treefmt = treefmt2; # 2024-06-28
>    libtransmission = lib.warn (transmission3Warning {prefix = "lib";}) libtransmission_3; # Added 2024-06-10
> +  tracker = lib.warn "tracker has been renamed to tinysparql" tinysparql; # Added 2024-09-30
> +  tracker-miners = lib.warn "tracker-miners has been renamed to localsearch" localsearch; # Added 2024-09-30

```suggestion
  tracker = tinysparql; # Added 2024-09-30
  tracker-miners = localsearch; # Added 2024-09-30
```
