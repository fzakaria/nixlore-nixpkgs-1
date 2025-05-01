From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenmap: init at 7.95
Date: Thu, 01 May 2025 06:31:27 +0000
Message-ID: <393262.rc2069900732@nixpkgs.nixlore.dev>
In-Reply-To: <393262.patch.61cfe16f4fe4@nixpkgs.nixlore.dev>
References: <393262@nixpkgs.nixlore.dev> <393262.patch.61cfe16f4fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393262#discussion_r2069900732
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    wrapGAppsHook3
> +    gobject-introspection
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    pygobject3
> +  ];
> +

```suggestion
  nativeCheckInputs = [
    nmap
  ];
```
Required by the test suite
