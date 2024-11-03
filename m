From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ultralytics_thop: init at 2.0.8
Date: Sun, 03 Nov 2024 10:37:35 +0000
Message-ID: <344322.rc1826951145@nixpkgs.nixlore.dev>
In-Reply-To: <344322.patch.15ac7325ab8a@nixpkgs.nixlore.dev>
References: <344322@nixpkgs.nixlore.dev> <344322.patch.15ac7325ab8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344322#discussion_r1826951145
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ultralytics_thop/default.nix b/pkgs/development/python-modules/ultralytics_thop/default.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, buildPythonPackage

Please make sure to format with the new formatter.
