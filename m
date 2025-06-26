From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schedule: init at 0-unstable-2025-03-17
Date: Thu, 26 Jun 2025 18:34:21 +0000
Message-ID: <419639.rc2169701680@nixpkgs.nixlore.dev>
In-Reply-To: <419639.patch.b4cd4ab074fd@nixpkgs.nixlore.dev>
References: <419639@nixpkgs.nixlore.dev> <419639.patch.b4cd4ab074fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419639#discussion_r2169701680
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/schedule/package.nix b/pkgs/by-name/sc/schedule/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    desktop-file-utils
> +    gtk4
> +    json-glib
> +    libadwaita
> +    gettext
> +  ];
> +
> +  dontBuildWithCmake = true;

Found: https://nixos.org/manual/nixpkgs/stable/#dont-use-cmake-configure
```suggestion
  dontUseCmakeConfigure = true;
```
