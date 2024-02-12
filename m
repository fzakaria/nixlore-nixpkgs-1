From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NIS One-Click-Backup
Date: Mon, 12 Feb 2024 09:31:24 +0000
Message-ID: <287497.rc1485919662@nixpkgs.nixlore.dev>
In-Reply-To: <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
References: <287497@nixpkgs.nixlore.dev> <287497.patch.ee28c27e50ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287497#discussion_r1485919662
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/one-click-backup/package.nix b/pkgs/by-name/on/one-click-backup/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> + # nativeBuildInputs = [
> + #   cmake
> + #   ninja
> + #   wrapQtAppsHook
> + #   extra-cmake-modules
> + # ];

I meant just `extra-cmake-modules`, not everything in `nativeBuildInputs`.

```suggestion
 nativeBuildInputs = [
   cmake
   ninja
   qt6.wrapQtAppsHook
 ];
```
