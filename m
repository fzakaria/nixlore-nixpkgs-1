From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jamulus: 3.10.0 -> 3.11.0
Date: Sun, 08 Dec 2024 11:36:17 +0000
Message-ID: <362464.rc1874769518@nixpkgs.nixlore.dev>
In-Reply-To: <362464.patch.cdfe22455a0e@nixpkgs.nixlore.dev>
References: <362464@nixpkgs.nixlore.dev> <362464.patch.cdfe22455a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362464#discussion_r1874769518
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -1,31 +1,32 @@
> [...]
> -    qtscript
> -    qtbase
> -    qtmultimedia
> -    qtdeclarative
> +    libsForQt5.qt5.qtscript
> +    libsForQt5.qt5.qtbase
> +    libsForQt5.qt5.qtmultimedia
> +    libsForQt5.qt5.qtdeclarative

```suggestion
    libsForQt5.qtscript
    libsForQt5.qtbase
    libsForQt5.qtmultimedia
    libsForQt5.qtdeclarative
```
