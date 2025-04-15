From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 15 Apr 2025 03:35:27 +0000
Message-ID: <398667.rc2043487323@nixpkgs.nixlore.dev>
In-Reply-To: <398667.r2766571721@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.r2766571721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2043487323
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4222,6 +4222,10 @@ with pkgs;
>      buildGoModule = buildGo123Module;
>    };
>  
> +  headplane = callPackage ../by-name/he/headplane { };
> +
> +  headplane-agent = callPackage ../by-name/he/headplane-agent { };
> +

packages in by-name are automatically called
```suggestion
```
