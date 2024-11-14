From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soteria: init module
Date: Thu, 14 Nov 2024 15:51:41 +0000
Message-ID: <355924.rc1842461734@nixpkgs.nixlore.dev>
In-Reply-To: <355924.patch.53712fa4a1bf@nixpkgs.nixlore.dev>
References: <355924@nixpkgs.nixlore.dev> <355924.patch.53712fa4a1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355924#discussion_r1842461734
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/soteria.nix b/nixos/modules/security/soteria.nix
> @@ -0,0 +1,50 @@
> [...]
> +      description = ''
> +        Whether to enable Soteria, a Polkit authentication agent
> +        for any desktop environment.
> +
> +        ::: {.note}
> +        You should only enable this if you are on a Desktop Environment that
> +        does not provide a graphical polkit authentication agent, or you are on
> +        a standalone window manager like or Wayland compositor.

```suggestion
        a standalone window manager or Wayland compositor.
```
