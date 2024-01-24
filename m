From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gplates: 2.3.0 -> 2.4
Date: Wed, 24 Jan 2024 11:00:30 +0000
Message-ID: <278165.rc1464744318@nixpkgs.nixlore.dev>
In-Reply-To: <278165.patch.4ee1815267b0@nixpkgs.nixlore.dev>
References: <278165@nixpkgs.nixlore.dev> <278165.patch.4ee1815267b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278165#discussion_r1464744318
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/gplates/default.nix b/pkgs/applications/science/misc/gplates/default.nix
> @@ -17,6 +16,7 @@
>  , python3
>  , qtxmlpatterns
>  , qwt
> +, qt5

```suggestion
, wrapQtAppsHook
```
