From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxedid: init at 0.0.33
Date: Tue, 30 Dec 2025 17:53:13 +0000
Message-ID: <345711.rc2653544058@nixpkgs.nixlore.dev>
In-Reply-To: <345711.patch.3fc24ecf34df@nixpkgs.nixlore.dev>
References: <345711@nixpkgs.nixlore.dev> <345711.patch.3fc24ecf34df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345711#discussion_r2653544058
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wx/wxedid/package.nix b/pkgs/by-name/wx/wxedid/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchzip {
> +    url = "https://downloads.sourceforge.net/project/wxedid/wxedid-${version}.tar.gz";
> +    hash = "sha256-ShO2e5rQCVBdgyg4iiFzFEywl2m9A+jILMGI+MT8qgo=";
> +  };
> +  nativeBuildInputs = [
> +    wrapGAppsHook3
> +    wxwidgets_3_3
> +  ];

```suggestion
  nativeBuildInputs = [
    wrapGAppsHook3
  ];

  buildInputs = [
    wxwidgets_3_3
  ];
```
