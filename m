From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ondsel: init at 2024.1.0
Date: Mon, 10 Jun 2024 15:13:03 +0000
Message-ID: <292995.rc1633424030@nixpkgs.nixlore.dev>
In-Reply-To: <292995.patch.5781e1bf41b3@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev> <292995.patch.5781e1bf41b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995#discussion_r1633424030
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/ondsel.nix b/pkgs/applications/graphics/freecad/ondsel.nix
> @@ -0,0 +1,70 @@
> [...]
> +        --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
> +    '';
> +
> +    postFixup =
> +      let
> +        feedstock = fetchFromGitHub {
> +          owner = "Ondsel-Development";
> +          repo = "freecad-feedstock";

```suggestion
          repo = "ondsel-es-feedstock";
```

Upstream moved.
