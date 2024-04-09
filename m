From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: 0.37.1 -> 0.38.1; hyprcursor: 0.1.5 -> 0.1.6; hyprlandPlugins.hy3: 0.36.0-unstable-2024-03-06 -> 0.38.0
Date: Tue, 09 Apr 2024 09:51:11 +0000
Message-ID: <301899.rc1557349861@nixpkgs.nixlore.dev>
In-Reply-To: <301899.patch.0b3d01046f27@nixpkgs.nixlore.dev>
References: <301899@nixpkgs.nixlore.dev> <301899.patch.0b3d01046f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301899#discussion_r1557349861
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcursor/package.nix b/pkgs/by-name/hy/hyprcursor/package.nix
> @@ -7,19 +7,22 @@
> [...]
>      owner = "hyprwm";
>      repo = "hyprcursor";
>      rev = "refs/tags/v${finalAttrs.version}";
> -    hash = "sha256-e6+fu30inlTIdflotS6l7qYusslKMNkhZVNLn9ZSogg=";
> +    hash = "sha256-qwmR2p1oc48Bj7gUDvb1oGL19Rjs2PmEmk4ChV01A5o=";
>    };
>  
> +  patches = [ ./fix-icon-dirs.patch ];

```suggestion
  patches = [
    # fix icon directories system search path
    ./fix-icon-dirs.patch
  ];
```
