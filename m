From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Tue, 19 Nov 2024 16:23:30 +0000
Message-ID: <349714.rc1848673103@nixpkgs.nixlore.dev>
In-Reply-To: <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev> <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#discussion_r1848673103
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9416,7 +9416,7 @@ with pkgs;
>    naabu = callPackage ../tools/security/naabu { };
>  
>    nagstamon = callPackage ../tools/misc/nagstamon {
> -    pythonPackages = python3Packages;
> +    qt6 = qt6Packages;

Is there a reason for not directly using `qt6Packages` in the derivation inputs ?
