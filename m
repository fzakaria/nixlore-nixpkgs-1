From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.scst: init at 3.8
Date: Thu, 14 Nov 2024 16:55:18 +0000
Message-ID: <293610.rc1842586173@nixpkgs.nixlore.dev>
In-Reply-To: <293610.patch.1afdea35d721@nixpkgs.nixlore.dev>
References: <293610@nixpkgs.nixlore.dev> <293610.patch.1afdea35d721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293610#discussion_r1842586173
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scst/default.nix b/pkgs/os-specific/linux/scst/default.nix
> @@ -0,0 +1,61 @@
> +{ lib, stdenv, bash, fetchFromGitHub, kernel }:

Please format with the new formatter
