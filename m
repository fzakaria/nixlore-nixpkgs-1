From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] retroarch: refactor
Date: Sat, 23 Nov 2024 12:56:35 +0000
Message-ID: <358405.rc1855190158@nixpkgs.nixlore.dev>
In-Reply-To: <358405.patch.600ffd15b214@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev> <358405.patch.600ffd15b214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405#discussion_r1855190158
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
> @@ -0,0 +1,208 @@
> [...]
> +          ;
> +        settings = {
> +          joypad_autoconfig_dir = "${retroarch-joypad-autoconfig}/share/libretro/autoconfig";
> +        } // settings;
> +      };
> +  };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
