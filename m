From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-whiskers: init at 2.4.0
Date: Thu, 06 Jun 2024 07:45:55 +0000
Message-ID: <317021.rc1628940427@nixpkgs.nixlore.dev>
In-Reply-To: <317021.patch.a7fdc4dceb75@nixpkgs.nixlore.dev>
References: <317021@nixpkgs.nixlore.dev> <317021.patch.a7fdc4dceb75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317021#discussion_r1628940427
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-whiskers/package.nix b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
> @@ -0,0 +1,25 @@
> +{ lib, fetchFromGitHub, rustPlatform, }:

```suggestion
{ lib, fetchFromGitHub, rustPlatform }:
```
