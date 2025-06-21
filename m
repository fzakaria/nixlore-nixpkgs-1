From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speki: init at 0.1.0
Date: Sat, 21 Jun 2025 16:09:04 +0000
Message-ID: <417442.rc2160073836@nixpkgs.nixlore.dev>
In-Reply-To: <417442.patch.f95deb11280e@nixpkgs.nixlore.dev>
References: <417442@nixpkgs.nixlore.dev> <417442.patch.f95deb11280e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417442#discussion_r2160073836
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speki/package.nix b/pkgs/by-name/sp/speki/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "spekispace";
> +    rev = "cc11bce95f63eda31f4e5fdf9df9736a36fe17b5";
> +    hash = "sha256-bv3WOw1FyfBTombSqyAVEWnP092s8OQzkKr5TwnyplE=";
> +  };
> +
> +  cargoHash = "sha256-ZHjompyL8xx9r5DWqIsyRa0Zq33f4Xngz8kNF0mdIzY=";
> +
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [
    pkg-config
    wrapGAppsHook3
  ];
```
