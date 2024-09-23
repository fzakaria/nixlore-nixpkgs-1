From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: Add libsecret for bitwarden
Date: Mon, 23 Sep 2024 03:33:14 +0000
Message-ID: <343845.rc1770741591@nixpkgs.nixlore.dev>
In-Reply-To: <343845.patch.8658b1b6481b@nixpkgs.nixlore.dev>
References: <343845@nixpkgs.nixlore.dev> <343845.patch.8658b1b6481b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343845#discussion_r1770741591
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -205,6 +205,8 @@ rec {
>        at-spi2-core
>        pciutils # for FreeCAD
>        pipewire # immersed-vr wayland support
> +
> +      libsecret

```suggestion
      libsecret # For bitwarden
```

LGTM except commit message and PR title.
