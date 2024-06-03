From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: init at 0.22.1
Date: Mon, 03 Jun 2024 18:04:36 +0000
Message-ID: <316110.rc1624859380@nixpkgs.nixlore.dev>
In-Reply-To: <316110@nixpkgs.nixlore.dev>
References: <316110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316110#discussion_r1624859380
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11490,7 +11490,7 @@ with pkgs;
>    opentelemetry-collector = callPackage ../tools/misc/opentelemetry-collector { };
>    opentelemetry-collector-contrib = callPackage ../tools/misc/opentelemetry-collector/contrib.nix { };
>  
> -  openvswitch-lts = callPackage ../by-name/op/openvswitch/lts.nix { };
> +  openvswitch-lts = callPackage ../py-name/op/openvswitch/lts.nix { };

```suggestion
  openvswitch-lts = callPackage ../by-name/op/openvswitch/lts.nix { };
```
I guess this is a typo?
