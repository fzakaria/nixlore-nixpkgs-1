From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shufflecake: init at 0.4.4
Date: Thu, 08 Feb 2024 13:38:10 +0000
Message-ID: <275805.rc1482990524@nixpkgs.nixlore.dev>
In-Reply-To: <275805@nixpkgs.nixlore.dev>
References: <275805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275805#discussion_r1482990524
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6416,6 +6416,8 @@ with pkgs;
>  
>    shisho = callPackage ../tools/security/shisho { };
>  
> +  shufflecake = linuxPackages_latest.callPackage ../os-specific/linux/shufflecake { };

```suggestion
```
