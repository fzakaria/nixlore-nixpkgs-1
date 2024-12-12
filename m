From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.rns: 0.8.6 -> 0.8.7, python312Packages.nomadnet: 0.5.4 -> 0.5.5
Date: Thu, 12 Dec 2024 08:37:02 +0000
Message-ID: <363954.rc1881600397@nixpkgs.nixlore.dev>
In-Reply-To: <363954.patch.c9bd8da9d2bd@nixpkgs.nixlore.dev>
References: <363954@nixpkgs.nixlore.dev> <363954.patch.c9bd8da9d2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363954#discussion_r1881600397
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nomadnet/default.nix b/pkgs/development/python-modules/nomadnet/default.nix
> @@ -21,7 +21,7 @@ buildPythonPackage rec {
>      owner = "markqvist";
>      repo = "NomadNet";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-4dHxwTHDe8aE/FFtf9jhOO1Wf3uU7KjBa/ngj8o5iMY=";
> +    hash = "sha256-uT5W/jea6vQ3XvtaTFcgvUz6K7FB3rEhtZGpjm0w7WY=";

```suggestion
    hash = "sha256-dwymJIsMDeVsG7eF45CgUPlZf3sEdwnxZ8OxT+gEQCs=";
```
