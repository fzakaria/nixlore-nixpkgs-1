From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.0.3 -> 2.1.2
Date: Sun, 02 Mar 2025 12:22:46 +0000
Message-ID: <385142.rc1976614538@nixpkgs.nixlore.dev>
In-Reply-To: <385142.patch.a3d898c2c89c@nixpkgs.nixlore.dev>
References: <385142@nixpkgs.nixlore.dev> <385142.patch.a3d898c2c89c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385142#discussion_r1976614538
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -81,6 +80,7 @@ let
>        bot-wxt1221
>      ];
>      platforms = lib.platforms.linux;
> +    badPlatforms = [ "aarch64-linux" ];

```suggestion
    badPlatforms = [
      # <Insert reason/error here>
      "aarch64-linux"
    ];
```
Can you please add an explanation for this?
