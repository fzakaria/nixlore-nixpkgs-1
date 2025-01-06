From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amber-secret: add changelog to meta
Date: Mon, 06 Jan 2025 01:51:34 +0000
Message-ID: <371251.rc1903419987@nixpkgs.nixlore.dev>
In-Reply-To: <371251.patch.44086f2d8ca0@nixpkgs.nixlore.dev>
References: <371251@nixpkgs.nixlore.dev> <371251.patch.44086f2d8ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371251#discussion_r1903419987
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/amber/default.nix b/pkgs/tools/security/amber/default.nix
> @@ -25,6 +25,7 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {

passthru.updateScript, nix-update-script
