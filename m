From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelpwnr: init at untable-2023-12-30, pixelpwner-server: init at 2024-03-13
Date: Tue, 04 Jun 2024 14:41:55 +0000
Message-ID: <314867.rc1626142481@nixpkgs.nixlore.dev>
In-Reply-To: <314867.patch.6af83985dbd9@nixpkgs.nixlore.dev>
References: <314867@nixpkgs.nixlore.dev> <314867.patch.6af83985dbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314867#discussion_r1626142481
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelpwnr/package.nix b/pkgs/by-name/pi/pixelpwnr/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, rustPlatform, fetchFromGitHub }:

While I think it is optional for now, it would be nice to format the file with nixfmt-rfc-style

```
nix run nixpkgs#nixfmt-rfc-style -- pkgs/by-name/pi/pixelpwnr/package.nix
```
