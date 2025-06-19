From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackmagic-desktop-video: 14.4.1 -> 15.0, add updateScript
Date: Thu, 19 Jun 2025 12:50:36 +0000
Message-ID: <418135.rc2156954853@nixpkgs.nixlore.dev>
In-Reply-To: <418135.patch.fc34ce8f3352@nixpkgs.nixlore.dev>
References: <418135@nixpkgs.nixlore.dev> <418135.patch.fc34ce8f3352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418135#discussion_r2156954853
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
> @@ -58,8 +60,24 @@ stdenv.mkDerivation (finalAttrs: {
>            "platform" = "Linux";
>            "policy" = true;
>          };
> +
> +        PRODUCT = "Desktop Video";
> +        VERSION = version;

```suggestion
        VERSION = finalAttrs.version;
```
