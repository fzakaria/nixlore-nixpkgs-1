From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipit: set meta.mainProgram
Date: Wed, 07 Feb 2024 01:36:02 +0000
Message-ID: <286829.rc1480778425@nixpkgs.nixlore.dev>
In-Reply-To: <286829.patch.2963dff5712e@nixpkgs.nixlore.dev>
References: <286829@nixpkgs.nixlore.dev> <286829.patch.2963dff5712e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286829#discussion_r1480778425
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipit/default.nix b/pkgs/applications/misc/clipit/default.nix
> @@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
>      inherit (src.meta) homepage;
>      license     = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
