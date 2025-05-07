From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.urwid-satext: init at 0.8.0-unstable-2023-04-08
Date: Wed, 07 May 2025 14:11:23 +0000
Message-ID: <404373.rc2077729908@nixpkgs.nixlore.dev>
In-Reply-To: <404373.patch.d65dcb5da828@nixpkgs.nixlore.dev>
References: <404373@nixpkgs.nixlore.dev> <404373.patch.d65dcb5da828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404373#discussion_r2077729908
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urwid-satext/default.nix b/pkgs/development/python-modules/urwid-satext/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    url = "https://repos.goffi.org/urwid-satext";
> +    rev = "6689aa54b20cb38731c68d4d39d86d01d25c21fa";
> +    hash = "sha256-llCONyYV2kVVmT4EsugnW9j5X5PIeYEnnk4i5rQnE0w=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = with python3Packages; [ setuptools ];

```suggestion
  build-system = [
    setuptools
  ];
```
