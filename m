From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fladder: init at 0.7.0
Date: Fri, 08 Aug 2025 22:46:22 +0000
Message-ID: <417030.rc2264094948@nixpkgs.nixlore.dev>
In-Reply-To: <417030.patch.9d279b2551b2@nixpkgs.nixlore.dev>
References: <417030@nixpkgs.nixlore.dev> <417030.patch.9d279b2551b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417030#discussion_r2264094948
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  buildInputs = [
> +    libdisplay-info
> +    mpv
> +    xorg.libXpresent
> +    xorg.libXScrnSaver
> +  ];
> +
> +  fixupPhase =

```suggestion
  postInstall =
```
I think `postInstall` may be better
