From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: build with nixpkgs harfbuzz
Date: Sun, 26 Jan 2025 20:36:18 +0000
Message-ID: <291770.rc1929867570@nixpkgs.nixlore.dev>
In-Reply-To: <291770.patch.c98ef4642cb9@nixpkgs.nixlore.dev>
References: <291770@nixpkgs.nixlore.dev> <291770.patch.c98ef4642cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291770#discussion_r1929867570
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/default.nix b/pkgs/tools/typesetting/tectonic/default.nix
> @@ -26,14 +26,15 @@ rustPlatform.buildRustPackage rec {
>      owner = "tectonic-typesetting";
>      repo = "tectonic";
>      rev = "tectonic@${version}";
> -    fetchSubmodules = true;
>      sha256 = "sha256-xZHYiaQ8ASUwu0ieHIXcjRaH06SQoB6OR1y7Ok+FjAs=";

Source hash should have been updated here. Fix is https://github.com/NixOS/nixpkgs/pull/377111.
