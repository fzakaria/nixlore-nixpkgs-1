From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mu-editor: init at 1.1.0-alpha.2
Date: Thu, 07 Mar 2024 11:49:04 +0000
Message-ID: <277443.rc1516027346@nixpkgs.nixlore.dev>
In-Reply-To: <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev> <277443.patch.b44a03e75499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443#discussion_r1516027346
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10154,6 +10154,8 @@ with pkgs;
>  
>    mtail = callPackage ../servers/monitoring/mtail { };
>  
> +  mu-editor = libsForQt5.callPackage ../applications/editors/mu { };

```suggestion
  mu-editor = callPackage ../applications/editors/mu { };
```
