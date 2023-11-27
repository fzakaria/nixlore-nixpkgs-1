From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invidtui: init at 0.3.6
Date: Mon, 27 Nov 2023 15:45:53 +0000
Message-ID: <270410.rc1406367118@nixpkgs.nixlore.dev>
In-Reply-To: <270410.r1750763000@nixpkgs.nixlore.dev>
References: <270410@nixpkgs.nixlore.dev> <270410.r1750763000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270410#discussion_r1406367118
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8377,6 +8377,8 @@ with pkgs;
>  
>    freetube = callPackage ../applications/video/freetube { };
>  
> +  invidtui = callPackage ../applications/video/invidtui { };
> +

```suggestion
```
New top-level packages should go to `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
