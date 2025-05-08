From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tail-tray: 0.2.21 -> 0.2.22
Date: Thu, 08 May 2025 14:49:22 +0000
Message-ID: <405140.rc2079874175@nixpkgs.nixlore.dev>
In-Reply-To: <405140.patch.9677ba266616@nixpkgs.nixlore.dev>
References: <405140@nixpkgs.nixlore.dev> <405140.patch.9677ba266616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405140#discussion_r2079874175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
> @@ -3,32 +3,41 @@
> [...]
>      davfs2
> +    extra-cmake-modules
> +  ];
> +
> +  cmakeFlags = [
> +    "-DKNOTIFICATIONS_ENABLED=ON"
> +    "-DDAVFS_ENABLED=ON"
> +    "-DCMAKE_BUILD_TYPE=\"Release\""

```suggestion
```
the cmake hook already sets this by default
