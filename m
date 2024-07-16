From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Tue, 16 Jul 2024 09:23:15 +0000
Message-ID: <323397.rc1679056928@nixpkgs.nixlore.dev>
In-Reply-To: <323397.patch.1ee322950d17@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev> <323397.patch.1ee322950d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#discussion_r1679056928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      autoPatchelfHook
> +    ];
> +
> +    unpackPhase = ''
> +      runHook preUnpack
> +      ${squashfsTools}/bin/unsquashfs "$src"

```suggestion
      unsquashfs "$src"
```
