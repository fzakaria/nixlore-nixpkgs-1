From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxedid: init at 0.0.33
Date: Mon, 28 Oct 2024 20:49:13 +0000
Message-ID: <345711.rc1819743459@nixpkgs.nixlore.dev>
In-Reply-To: <345711.patch.3fc24ecf34df@nixpkgs.nixlore.dev>
References: <345711@nixpkgs.nixlore.dev> <345711.patch.3fc24ecf34df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345711#discussion_r1819743459
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wx/wxedid/package.nix b/pkgs/by-name/wx/wxedid/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +  buildInputs = [
> +    gsettings-desktop-schemas
> +    wxGTK32
> +  ];

```suggestion
  nativeBuildInputs = [
    wrapGAppsHook3
  ];

  buildInputs = [
    wxGTK32
  ];
```
