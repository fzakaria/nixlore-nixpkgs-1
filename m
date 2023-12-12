From: "CarlosCraveiro" <CarlosCraveiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Tue, 12 Dec 2023 04:26:58 +0000
Message-ID: <273641.rc1423388031@nixpkgs.nixlore.dev>
In-Reply-To: <273641.rc1423355426@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev> <273641.rc1423355426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#discussion_r1423388031
X-GitHub-Login: CarlosCraveiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39843,6 +39843,8 @@ with pkgs;
>  
>    qucs-s = qt6Packages.callPackage ../applications/science/electronics/qucs-s { };
>  
> +  simulide = callPackage ../applications/science/electronics/simulide { };

I added my package to pkgs/by-name. It seems it is building fine by doing:

```bash
nix-build -A simulide
```

But i don't know why now the new syntax ``` nix run .#simulide``` and ```nix build #simulide``` stoped working. Is it some limitation of ```pkgs/by-name``` or something that I did wrong?
