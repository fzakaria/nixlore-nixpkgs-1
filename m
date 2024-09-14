From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/noneGraphicalOverlay: rename from noXlibs to reduce confusion
Date: Sat, 14 Sep 2024 22:52:31 +0000
Message-ID: <341909.rc1759884006@nixpkgs.nixlore.dev>
In-Reply-To: <341909.patch.edfc00ae07d8@nixpkgs.nixlore.dev>
References: <341909@nixpkgs.nixlore.dev> <341909.patch.edfc00ae07d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341909#discussion_r1759884006
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/none-graphic-overlay.nix b/nixos/modules/config/none-graphic-overlay.nix
> @@ -1,22 +1,39 @@
> [...]
>        default = false;
>        description = ''
> -        Switch off the options in the default configuration that
> -        require X11 libraries. This includes client-side font
> -        configuration and SSH forwarding of X11 authentication
> -        in. Thus, you probably do not want to enable this option if
> -        you want to run X11 programs on this machine via SSH.
> +        This is an advanced options that switches off options in the default configuration that require GUI libraries

```suggestion
        This is an advanced option that switches off options in the default configuration that require GUI libraries
```
