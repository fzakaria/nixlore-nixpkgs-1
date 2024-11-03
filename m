From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplumber: init at 0.39.2
Date: Sun, 03 Nov 2024 19:03:22 +0000
Message-ID: <344346.rc1827046005@nixpkgs.nixlore.dev>
In-Reply-To: <344346.patch.11d10df01add@nixpkgs.nixlore.dev>
References: <344346@nixpkgs.nixlore.dev> <344346.patch.11d10df01add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344346#discussion_r1827046005
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/inputplumber.nix b/nixos/modules/services/hardware/inputplumber.nix
> @@ -0,0 +1,38 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

```suggestion
```
Add `lib.` below, or use a more specific inherit expression.
