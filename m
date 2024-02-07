From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dxx-rebirth: unstable-2023-03-23 -> 0-unstable-2024-01-13
Date: Wed, 07 Feb 2024 23:20:42 +0000
Message-ID: <287079.rc1482217047@nixpkgs.nixlore.dev>
In-Reply-To: <287079.patch.db1b45e6acc4@nixpkgs.nixlore.dev>
References: <287079@nixpkgs.nixlore.dev> <287079.patch.db1b45e6acc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287079#discussion_r1482217047
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dxx-rebirth/default.nix b/pkgs/games/dxx-rebirth/default.nix
> @@ -22,13 +23,13 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "dxx-rebirth";
> -  version = "unstable-2023-03-23";
> +  version = "unstable-2024-01-13";

```suggestion
  version = "0-unstable-2024-01-13";
```

According to more recent contributing guide.
