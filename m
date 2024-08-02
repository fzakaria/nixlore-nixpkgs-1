From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Fri, 02 Aug 2024 07:41:34 +0000
Message-ID: <303010.rc1701435126@nixpkgs.nixlore.dev>
In-Reply-To: <303010.r2214896556@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev> <303010.r2214896556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#discussion_r1701435126
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30657,6 +30657,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) AVFoundation Carbon Cocoa CoreAudio Kernel OpenGL;
>    };
>  
> +  fyne = callPackage ../by-name/fy/fyne/package.nix {
> +    inherit (darwin.apple_sdk.frameworks) Carbon;
> +  };
> +

This can be omitted if the other suggestions ~~above~~ are accepted.
```suggestion
```
