From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added games/gnoll dice roller
Date: Thu, 30 Nov 2023 20:25:55 +0000
Message-ID: <266976.rc1411223465@nixpkgs.nixlore.dev>
In-Reply-To: <266976.r1758382834@nixpkgs.nixlore.dev>
References: <266976@nixpkgs.nixlore.dev> <266976.r1758382834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266976#discussion_r1411223465
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37873,6 +37873,8 @@ with pkgs;
>      inherit (gnome2) GConf libgnome libgnomeui;
>    };
>  
> +  gnoll = callpackage ../games/gnoll { };
> +

```suggestion
```
