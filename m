From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/noneGraphicalOverlay: rename from noXlibs to reduce confusion
Date: Sat, 14 Sep 2024 22:53:15 +0000
Message-ID: <341909.rc1759884284@nixpkgs.nixlore.dev>
In-Reply-To: <341909.patch.edfc00ae07d8@nixpkgs.nixlore.dev>
References: <341909@nixpkgs.nixlore.dev> <341909.patch.edfc00ae07d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341909#discussion_r1759884284
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/none-graphic-overlay.nix b/nixos/modules/config/none-graphic-overlay.nix
> @@ -1,22 +1,39 @@
> [...]
> +        and adds overlays to remove such dependencies in some packages.
> +        This includes client-side font configuration and SSH forwarding of X11 authentication.
> +        Thus, you do *not* want to enable this option on a graphical system or if you want to run X11 programs via SSH.
> +
> +        ::: {.warning}
> +        The added overlays cause package rebuilds due to cache misses.
> +        Also some packages might fail to build due to the added overlays.
> +        When enabling this option you should be able to recognize such build failures and act accordingly on them.

nit:
```suggestion
        When enabling this option you should be able to recognize such build failures and act on them accordingly.
```
