From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc-tweaks-gtk: init at 0-unstable-2024-04-07
Date: Sun, 28 Apr 2024 11:32:31 +0000
Message-ID: <307434.rc1582089156@nixpkgs.nixlore.dev>
In-Reply-To: <307434.patch.3f03d0a43c08@nixpkgs.nixlore.dev>
References: <307434@nixpkgs.nixlore.dev> <307434.patch.3f03d0a43c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307434#discussion_r1582089156
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labwc-tweaks-gtk/package.nix b/pkgs/by-name/la/labwc-tweaks-gtk/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    substituteInPlace theme.c --replace /usr/share /run/current-system/sw/share
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    homepage = "https://github.com/labwc/labwc-tweaks-gtk";
> +    description = "Configuration gui app for labwc";

```suggestion
    description = "Configuration gui app for labwc; gtk fork";
```
