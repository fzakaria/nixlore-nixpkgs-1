From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion-qt5: remove
Date: Sat, 24 May 2025 13:59:11 +0000
Message-ID: <410503.rc2105830894@nixpkgs.nixlore.dev>
In-Reply-To: <410503.patch.13be7c056b7e@nixpkgs.nixlore.dev>
References: <410503@nixpkgs.nixlore.dev> <410503.patch.13be7c056b7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410503#discussion_r2105830894
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1620,6 +1620,7 @@ mapAliases {
>    qtcurve = throw "'qtcurve' has been renamed to/replaced by 'libsForQt5.qtcurve'"; # Converted to throw 2024-10-17
>    qtile-unwrapped = python3.pkgs.qtile; # Added 2023-05-12
>    quantum-espresso-mpi = quantum-espresso; # Added 2023-11-23
> +  quaternion-qt5 = throw "'quaternion' dropped Qt5 support with v0.0.97.1"; # Added 2025-05-24

```suggestion
  quaternion-qt5 = throw "'quaternion-qt5' has been removed as quaternion dropped Qt5 support with v0.0.97.1"; # Added 2025-05-24
```
