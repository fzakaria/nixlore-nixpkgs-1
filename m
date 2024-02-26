From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtgreet: init at 2.0.1
Date: Mon, 26 Feb 2024 10:01:22 +0000
Message-ID: <291531.rc1502335036@nixpkgs.nixlore.dev>
In-Reply-To: <291531.patch.a14f14d4daff@nixpkgs.nixlore.dev>
References: <291531@nixpkgs.nixlore.dev> <291531.patch.a14f14d4daff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291531#discussion_r1502335036
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31493,6 +31493,7 @@ with pkgs;
>      dlm = callPackage ../applications/display-managers/greetd/dlm.nix { };
>      greetd = callPackage ../applications/display-managers/greetd { };
>      gtkgreet = callPackage ../applications/display-managers/greetd/gtkgreet.nix { };
> +    qtgreet = callPackage ../applications/display-managers/greetd/qtgreet.nix { };

```suggestion
    qtgreet = qt6Packages.callPackage ../applications/display-managers/greetd/qtgreet.nix { };
```
