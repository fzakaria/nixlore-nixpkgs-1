From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamspeak5_client: 5.0.0-beta77 -> 6.0.0-beta2; teamspeak refactors
Date: Wed, 05 Feb 2025 19:18:02 +0000
Message-ID: <377748.rc1943542116@nixpkgs.nixlore.dev>
In-Reply-To: <377748.patch.a8c8d69ddf70@nixpkgs.nixlore.dev>
References: <377748@nixpkgs.nixlore.dev> <377748.patch.a8c8d69ddf70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377748#discussion_r1943542116
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
> @@ -72,8 +74,8 @@ stdenv.mkDerivation rec {
>      (makeDesktopItem {
>        name = "TeamSpeak";
>        exec = "TeamSpeak";
> -      icon = pname;
> -      desktopName = pname;
> +      icon = finalAttrs.pname;
> +      desktopName = finalAttrs.pname;

```suggestion
      desktopName = "teamspeak6-client";
```
