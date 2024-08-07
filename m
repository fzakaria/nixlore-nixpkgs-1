From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: added zenity to dependencies
Date: Wed, 07 Aug 2024 09:46:23 +0000
Message-ID: <332917.rc1706714210@nixpkgs.nixlore.dev>
In-Reply-To: <332917.patch.a2d28faa8672@nixpkgs.nixlore.dev>
References: <332917@nixpkgs.nixlore.dev> <332917.patch.a2d28faa8672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332917#discussion_r1706714210
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -8,6 +8,9 @@
>  , gradle
>  , jdk17
>  
> +# from https://github.com/NixOS/nixpkgs/issues/332831

Usually comments like this one go near the use site. In this case I'd remove it entirely, since it's just a regular runtime exe dependency

```suggestion
```
