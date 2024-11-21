From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Thu, 21 Nov 2024 16:00:09 +0000
Message-ID: <354543.rc1852413705@nixpkgs.nixlore.dev>
In-Reply-To: <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.patch.ee2bb9be3e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1852413705
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/convert-license.nix b/pkgs/data/fonts/nerd-fonts/convert-license.nix
> @@ -0,0 +1,28 @@
> [...]
> +    "LicenseRef-UbuntuFont" = ls.ufl;
> +    "LicenseRef-VicFieger" = ls.free; # upstream `src/unpatched-fonts/HeavyData/Vic Fieger License.txt`
> +    "MIT OR OFL-1.1-no-RFN" = ls.mit;
> +    "OFL-1.1-RFN" = ls.ofl;
> +    "OFL-1.1-no-RFN or LGPL-2.1-only" = ls.ofl;
> +    "OFL-1.1-no-RFN" = ls.ofl;
> +  }
> +)

```suggestion
))
```
