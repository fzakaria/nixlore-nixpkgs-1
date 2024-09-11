From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: support glob
Date: Wed, 11 Sep 2024 09:04:46 +0000
Message-ID: <340800.rc1753705809@nixpkgs.nixlore.dev>
In-Reply-To: <340800.patch.24948e536b82@nixpkgs.nixlore.dev>
References: <340800@nixpkgs.nixlore.dev> <340800.patch.24948e536b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340800#discussion_r1753705809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
> @@ -48,22 +49,23 @@ in
> [...]
> +        "image/*" = [
>            "sxiv.desktop"
>            "gimp.desktop"
>          ];
>        };
>        description = ''
>          Sets the default applications for given mimetypes. See the
>          [specifications](https://specifications.freedesktop.org/mime-apps-spec/mime-apps-spec-latest.html#default) for more information.

https://specifications.freedesktop.org/mime-apps-spec/latest/default.html
