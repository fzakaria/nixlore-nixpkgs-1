From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Isobiscuit package
Date: Mon, 17 Mar 2025 18:44:04 +0000
Message-ID: <390678.rc1999408864@nixpkgs.nixlore.dev>
In-Reply-To: <390678.patch.40c8addcaff6@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev> <390678.patch.40c8addcaff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678#discussion_r1999408864
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -964,6 +964,9 @@ with pkgs;
>    };
>  
>    alice-tools-qt5 = libsForQt5.callPackage ../tools/games/alice-tools { };
> +  isobiscuit = callPackage ../by-name/is/isobiscuit/package.nix {
> +    buildPythonPackage = python3Packages.buildPythonPackage;
> +  };

```suggestion
```
