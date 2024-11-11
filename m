From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: restore sfm module
Date: Mon, 11 Nov 2024 16:47:29 +0000
Message-ID: <349383.rc1836953803@nixpkgs.nixlore.dev>
In-Reply-To: <349383.patch.029555ec8d58@nixpkgs.nixlore.dev>
References: <349383@nixpkgs.nixlore.dev> <349383.patch.029555ec8d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349383#discussion_r1836953803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -398,10 +400,13 @@ effectiveStdenv.mkDerivation {
>      pkg-config
>      unzip
>    ] ++ optionals enablePython [

```suggestion
```
