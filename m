From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sddm.theme => sddm.themePackage
Date: Mon, 09 Jun 2025 09:01:04 +0000
Message-ID: <412905.rc2135335795@nixpkgs.nixlore.dev>
In-Reply-To: <412905.r2909418829@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev> <412905.r2909418829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905#discussion_r2135335795
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dracula-theme/package.nix b/pkgs/by-name/dr/dracula-theme/package.nix
> @@ -1,25 +1,60 @@
> [...]
> +    };
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/dracula/gtk";
> +      license = licenses.gpl3;
> +
> +      maintainers = with maintainers; [ alexarice ];
> +    };

```suggestion
    meta = {
      homepage = "https://github.com/dracula/gtk";
      license = lib.licenses.gpl3;

      maintainers = with lib.maintainers; [ alexarice ];
    };
```
