From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brewtarget: 3.0.5 -> 4.0.17
Date: Tue, 06 May 2025 17:27:17 +0000
Message-ID: <390422.rc2075950753@nixpkgs.nixlore.dev>
In-Reply-To: <390422.patch.ed8c3cb662bc@nixpkgs.nixlore.dev>
References: <390422@nixpkgs.nixlore.dev> <390422.patch.ed8c3cb662bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390422#discussion_r2075950753
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brewtarget/package.nix b/pkgs/by-name/br/brewtarget/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    pandoc
> +  ];
> +  buildInputs = with qt6Packages; [
> +    boost
> +    qtbase
> +    qttools
> +    qtmultimedia
> +    qtsvg

```suggestion
    qt6Packages.qtbase
    qt6Packages.qttools
    qt6Packages.qtmultimedia
    qt6Packages.qtsvg
```
