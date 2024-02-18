From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.3.3 -> 0.4
Date: Sun, 18 Feb 2024 09:59:04 +0000
Message-ID: <289670.rc1493718940@nixpkgs.nixlore.dev>
In-Reply-To: <289670.patch.44c1bc1e4234@nixpkgs.nixlore.dev>
References: <289670@nixpkgs.nixlore.dev> <289670.patch.44c1bc1e4234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289670#discussion_r1493718940
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -136,7 +137,7 @@ rustPlatform.buildRustPackage {
>    meta = with lib; {

Consider adding the changelog.

`changelog = "https://codeberg.org/solver-orgz/treedome/releases/tag/${version}"`
