From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cozy: 1.2.1 -> 1.3.0 (was: apply upstream patch to fix invalidversion issue)
Date: Mon, 04 Mar 2024 23:00:31 +0000
Message-ID: <291400.rc1511905739@nixpkgs.nixlore.dev>
In-Reply-To: <291400.patch.c43a2853d1ca@nixpkgs.nixlore.dev>
References: <291400@nixpkgs.nixlore.dev> <291400.patch.c43a2853d1ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291400#discussion_r1511905739
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy/default.nix b/pkgs/applications/audio/cozy/default.nix
> @@ -8,27 +8,28 @@
> [...]
> +, libadwaita
>  , libdazzle
>  , python3Packages
>  , cairo
>  , gettext
>  , gnome
>  , pantheon
> +, fetchpatch

```suggestion
```
