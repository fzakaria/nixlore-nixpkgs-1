From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: support glob
Date: Tue, 10 Sep 2024 15:38:09 +0000
Message-ID: <340800.rc1752218358@nixpkgs.nixlore.dev>
In-Reply-To: <340800.patch.24948e536b82@nixpkgs.nixlore.dev>
References: <340800@nixpkgs.nixlore.dev> <340800.patch.24948e536b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340800#discussion_r1752218358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/mime.nix b/nixos/modules/config/xdg/mime.nix
> @@ -32,14 +32,15 @@ in
> [...]
>            "nvim.desktop"
>            "codium.desktop"
>          ];
>        };
>        description = ''
>          Adds associations between mimetypes and applications. See the
>          [specifications](https://specifications.freedesktop.org/mime-apps-spec/mime-apps-spec-latest.html#associations) for more information.
> +        Glob is supported.

Does that mean ``*/*`` or ``text/*`` or ``*``?
