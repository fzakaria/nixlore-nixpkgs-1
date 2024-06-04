From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamPackages.steamcmd: add mainProgram, fix fetch url to use an archive
Date: Tue, 04 Jun 2024 23:35:03 +0000
Message-ID: <312753.rc1626748332@nixpkgs.nixlore.dev>
In-Reply-To: <312753.patch.8594a15fd2f2@nixpkgs.nixlore.dev>
References: <312753@nixpkgs.nixlore.dev> <312753.patch.8594a15fd2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312753#discussion_r1626748332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/steamcmd.nix b/pkgs/games/steam/steamcmd.nix
> @@ -7,8 +7,8 @@ stdenv.mkDerivation {
>    version = "20180104"; # According to steamcmd_linux.tar.gz mtime
>  
>    src = fetchurl {
> -    url = "https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz";
> -    sha256 = "0z0y0zqvhydmfc9y9vg5am0vz7m3gbj4l2dwlrfz936hpx301gyf";
> +    url = "https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz";
> +    sha256 = "sha256-zr8ARr/QjPRdprwJSuR6o56/QVXl7eQTc7V5uPEHHnw=";

```suggestion
    hash = "sha256-zr8ARr/QjPRdprwJSuR6o56/QVXl7eQTc7V5uPEHHnw=";
```
