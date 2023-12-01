From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greenfoot: 3.8.1 -> 3.8.2
Date: Fri, 01 Dec 2023 19:32:12 +0000
Message-ID: <271499.rc1412497977@nixpkgs.nixlore.dev>
In-Reply-To: <271499.patch.6ecbda288b4a@nixpkgs.nixlore.dev>
References: <271499@nixpkgs.nixlore.dev> <271499.patch.6ecbda288b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271499#discussion_r1412497977
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/greenfoot/default.nix b/pkgs/applications/editors/greenfoot/default.nix
> @@ -2,14 +2,14 @@
> [...]
>  
>    src = fetchurl {
>      # We use the deb here. First instinct might be to go for the "generic" JAR
>      # download, but that is actually a graphical installer that is much harder
>      # to unpack than the deb.
>      url = "https://www.greenfoot.org/download/files/Greenfoot-linux-${builtins.replaceStrings ["."] [""] version}.deb";
> -    sha256 = "sha256-utGSAbP74O1t1iEoN0CwiZVc8HxdCxhozPPMwQCtkEE=";
> +    sha256 = "sha256-wpmgWtx2jTDjt+7p6HcjU/uy1PRmnAHpJ1rOYb+hV+U=";

```suggestion
    hash = "sha256-wpmgWtx2jTDjt+7p6HcjU/uy1PRmnAHpJ1rOYb+hV+U=";
```
