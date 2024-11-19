From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Tue, 19 Nov 2024 17:01:43 +0000
Message-ID: <355563.rc1848734414@nixpkgs.nixlore.dev>
In-Reply-To: <355563.patch.5948ea21c828@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev> <355563.patch.5948ea21c828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#discussion_r1848734414
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sni/package.nix b/pkgs/by-name/sn/sni/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  buildInputs = [
> +    libayatana-appindicator
> +    gtk3
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config

```suggestion
  ];

  nativeBuildInputs = [
    pkg-config
    wrapGAppsHook3
```
