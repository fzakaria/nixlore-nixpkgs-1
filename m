From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] streamdeck-ui: 3.1.0 -> 4.1.2
Date: Tue, 11 Jun 2024 20:01:44 +0000
Message-ID: <318899.rc1635416315@nixpkgs.nixlore.dev>
In-Reply-To: <318899.rc1634933539@nixpkgs.nixlore.dev>
References: <318899@nixpkgs.nixlore.dev> <318899.rc1634933539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318899#discussion_r1635416315
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -74,33 +94,41 @@ python3Packages.buildPythonApplication rec {
> [...]
> +      cairosvg
> +      pillow
> +      pynput
> +      pyside6
> +      streamdeck
> +      xlib
> +      importlib-metadata_6
> +    ]

Added, thanks
