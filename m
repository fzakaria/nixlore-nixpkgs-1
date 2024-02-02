From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pio: init at 0.4.0
Date: Fri, 02 Feb 2024 01:18:53 +0000
Message-ID: <280590.rc1475400891@nixpkgs.nixlore.dev>
In-Reply-To: <280590.patch.319edfa258f2@nixpkgs.nixlore.dev>
References: <280590@nixpkgs.nixlore.dev> <280590.patch.319edfa258f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280590#discussion_r1475400891
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pio/package.nix b/pkgs/by-name/pi/pio/package.nix
> @@ -0,0 +1,24 @@
> +{ lib, rustPlatform, fetchFromGitHub, stdenv }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub }:
```
