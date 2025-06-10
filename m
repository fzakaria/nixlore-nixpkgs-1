From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sideswap: init at 1.8.0
Date: Tue, 10 Jun 2025 04:16:27 +0000
Message-ID: <415100.rc2136876286@nixpkgs.nixlore.dev>
In-Reply-To: <415100.patch.bd0770a8ede4@nixpkgs.nixlore.dev>
References: <415100@nixpkgs.nixlore.dev> <415100.patch.bd0770a8ede4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415100#discussion_r2136876286
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      icon = "sideswap";
> +      comment = meta.description;
> +      categories = [
> +        "Finance"
> +        "Network"
> +      ];
> +      startupNotify = true;
> +      startupWMClass = "sideswap";

You are right. The right value is "Sideswap".

I checked with the released binary (AppImage).
```
$ xprop | grep WM_CLASS
WM_CLASS(STRING) = "sideswap", "Sideswap"
```
I updated it.
