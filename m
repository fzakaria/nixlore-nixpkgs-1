From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edfbrowser: init at 2.05
Date: Wed, 27 Dec 2023 18:54:30 +0000
Message-ID: <277155.rc1437204016@nixpkgs.nixlore.dev>
In-Reply-To: <277155.patch.4cb47feeec77@nixpkgs.nixlore.dev>
References: <277155@nixpkgs.nixlore.dev> <277155.patch.4cb47feeec77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277155#discussion_r1437204016
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/edfbrowser/default.nix b/pkgs/applications/misc/edfbrowser/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitLab, qmake, qtbase, wrapQtAppsHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "edfbrowser";
> +  version = "v2.05";

```suggestion
  version = "2.05";
```
