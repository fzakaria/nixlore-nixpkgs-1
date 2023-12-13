From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud28: init at 28.0.0; nextcloud28Packages: init
Date: Wed, 13 Dec 2023 21:38:03 +0000
Message-ID: <274000.rc1425911424@nixpkgs.nixlore.dev>
In-Reply-To: <274000.patch.bb49826a7a35@nixpkgs.nixlore.dev>
References: <274000@nixpkgs.nixlore.dev> <274000.patch.bb49826a7a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274000#discussion_r1425911424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -1,4 +1,4 @@
> -args@{ pkgs, nextcloudVersion ? 22, ... }:
> +args@{ pkgs, nextcloudVersion ? 28, ... }:

Maybe we should drop this completely because it wasn't updated for ages.

```suggestion
args@{ pkgs, nextcloudVersion, ... }:
```
