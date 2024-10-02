From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: remove version number from name
Date: Wed, 02 Oct 2024 15:01:16 +0000
Message-ID: <345754.rc1784714238@nixpkgs.nixlore.dev>
In-Reply-To: <345754.patch.4e3b69e11085@nixpkgs.nixlore.dev>
References: <345754@nixpkgs.nixlore.dev> <345754.patch.4e3b69e11085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345754#discussion_r1784714238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -152,4 +151,6 @@ buildFHSEnv {
>      ${lib.toShellVars extraEnv}
>      exec ${plex-desktop}/Plex.sh
>    '';
> +  passthru.updateScript = ./update.sh;
> +  inherit pname version meta;

```suggestion
```
