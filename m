From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Tail-tray
Date: Sun, 16 Feb 2025 21:23:01 +0000
Message-ID: <380047.rc1957417572@nixpkgs.nixlore.dev>
In-Reply-To: <380047.patch.dfd2eb6184e0@nixpkgs.nixlore.dev>
References: <380047@nixpkgs.nixlore.dev> <380047.patch.dfd2eb6184e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380047#discussion_r1957417572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nativeBuildInputs = with kdePackages; [
> +    wrapQtAppsHook
> +    qttools
> +  ];
> +
> +  buildInputs = with kdePackages; [
> +    cmake
> +    pkg-config

```suggestion
    cmake
    pkg-config
    qttools
    wrapQtAppsHook
  ];

  buildInputs = with kdePackages; [
```
