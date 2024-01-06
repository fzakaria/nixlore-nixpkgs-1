From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmd-wrapped: init at 0.1.1
Date: Sat, 06 Jan 2024 03:08:07 +0000
Message-ID: <278998.rc1443592615@nixpkgs.nixlore.dev>
In-Reply-To: <278998.rc1443495948@nixpkgs.nixlore.dev>
References: <278998@nixpkgs.nixlore.dev> <278998.rc1443495948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278998#discussion_r1443592615
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmd-unwrapped/package.nix b/pkgs/by-name/cm/cmd-unwrapped/package.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cmd-wrapped";

typo, sorry......
