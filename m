From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esp-generate: init at 0.1.0
Date: Mon, 25 Nov 2024 20:38:36 +0000
Message-ID: <356173.rc1857316928@nixpkgs.nixlore.dev>
In-Reply-To: <356173.patch.e366fef2f1e6@nixpkgs.nixlore.dev>
References: <356173@nixpkgs.nixlore.dev> <356173.patch.e366fef2f1e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356173#discussion_r1857316928
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esp-generate/package.nix b/pkgs/by-name/es/esp-generate/package.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchFromGitHub, rustPlatform }:

Please format with the new formatter. (See CI log for instructions)
