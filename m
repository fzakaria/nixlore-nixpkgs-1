From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rana: init at 0.5.4
Date: Tue, 09 Jul 2024 19:01:34 +0000
Message-ID: <325911.rc1671021941@nixpkgs.nixlore.dev>
In-Reply-To: <325911@nixpkgs.nixlore.dev>
References: <325911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325911#discussion_r1671021941
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26224,6 +26224,8 @@ with pkgs;
>    radicale2 = callPackage ../servers/radicale/2.x.nix { };
>    radicale3 = radicale;
>  
> +  rana = callPackage ../by-name/ra/rana/default.nix { };
> +

```suggestion
```
